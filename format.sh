#!/usr/bin/env bash
set -euo pipefail

blkdiscard -f /dev/nvme0n1
parted -s /dev/nvme0n1 -- mklabel gpt

parted -s /dev/nvme0n1 -- mkpart ESP fat32 1MiB 1025MiB
parted -s /dev/nvme0n1 -- set 1 esp on
parted -s /dev/nvme0n1 -- mkpart root ext4 1025MiB 100%

udevadm settle

mkfs.fat -F 32 /dev/nvme0n1p1
mkfs.ext4 -F /dev/nvme0n1p2

udevadm settle

mount /dev/nvme0n1p2 /mnt
mount --mkdir /dev/nvme0n1p1 /mnt/boot
mount --mkdir /dev/sda /mnt/mnt/hdd
