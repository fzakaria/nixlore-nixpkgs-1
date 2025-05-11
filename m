From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sun, 11 May 2025 17:17:51 +0000
Message-ID: <406184.rc2083576531@nixpkgs.nixlore.dev>
In-Reply-To: <406184.patch.4e440ec12443@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.patch.4e440ec12443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2083576531
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -68,18 +68,25 @@ fi
> [...]
> -    if ! [[ "$(findmnt --direction backward --first-only --noheadings --output OPTIONS /nix/store)" =~ (^|,)ro(,|$) ]]; then
> -        if [ -z "$container" ]; then
> -            mount --bind /nix/store /nix/store
> -        else
> -            mount --rbind /nix/store /nix/store
> -        fi
> -        mount -o remount,ro,bind /nix/store
> +    if ! [[ "$(findmnt --direction backward --first-only --noheadings --output OPTIONS /nix/store)" =~ (^|,)"$mount_opt"(,|$) ]]; then

We should probably hold onto this findmnt output instead of calling it every single time
