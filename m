From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sat, 17 May 2025 04:49:06 +0000
Message-ID: <406184.rc2093909663@nixpkgs.nixlore.dev>
In-Reply-To: <406184.rc2093897371@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.rc2093897371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2093909663
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -61,25 +61,42 @@ else
> [...]
> -    if ! [[ "$(findmnt --direction backward --first-only --noheadings --output OPTIONS /nix/store)" =~ (^|,)ro(,|$) ]]; then
> -        if [ -z "$container" ]; then
> -            mount --bind /nix/store /nix/store
> -        else
> -            mount --rbind /nix/store /nix/store
> -        fi
> -        mount -o remount,ro,bind /nix/store
> +    if ! [[ "$current_opts" =~ (^|,)"$mount_opt"(,|$) ]]; then

In #375257, we changed the regex to detect mount options to the above because the previous one was `ro(,|$)`. This was a false positive on things like `errors=remount-ro,foo` and resulted in the Nix store not being remounted ro. This regex instead matches any of `ro`, `ro,foo`, `foo,ro`, or `foo,ro,bar`, except with any of the given mount options instead of just ro.
