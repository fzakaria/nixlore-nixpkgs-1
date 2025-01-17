From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] install-grub.pl: support bindmounts
Date: Fri, 17 Jan 2025 23:54:26 +0000
Message-ID: <374398.rc1920882187@nixpkgs.nixlore.dev>
In-Reply-To: <374398.patch.986445f05604@nixpkgs.nixlore.dev>
References: <374398@nixpkgs.nixlore.dev> <374398.patch.986445f05604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374398#discussion_r1920882187
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -217,30 +175,6 @@ sub GrubFs {
> [...]
> -                if ($#paths > 0) {
> -                    die "Btrfs returned multiple paths for a single subvolume id, mountpoint @{[$fs->mount]}\n";
> -                } elsif ($#paths != 0) {
> -                    die "Btrfs did not return a path for the subvolume at @{[$fs->mount]}\n";
> -                }
> -                $path = "/$paths[0]$path";
> -            }
> -        }

Btrfs no longer needs to be treated specially here since `$fs->root` will contain the subvolume path and will be resolved the same way bind mounts are resolved.
