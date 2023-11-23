From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: regression bcachefs cannot be used with /dev/disk/by-* anymore
Date: Thu, 23 Nov 2023 06:52:10 +0000
Message-ID: <268123.c1823888004@nixpkgs.nixlore.dev>
In-Reply-To: <268123@nixpkgs.nixlore.dev>
References: <268123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268123#issuecomment-1823888004
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 23.11 branch, multi-device `mount -t bcachefs UUID=<uuid> /mountpoint` fails for me with `ERROR - bcachefs_rust::cmd_mount: Fatal error: Invalid argument`

dmesg shows `bch2_fs_open() bch_fs_open err opening /dev/sda: insufficient_devices_to_start`

I haven't yet checked whether it's any different in initrd
