From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sat, 17 May 2025 04:25:15 +0000
Message-ID: <406184.rc2093897371@nixpkgs.nixlore.dev>
In-Reply-To: <406184.patch.4e440ec12443@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.patch.4e440ec12443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2093897371
X-GitHub-Login: ElvishJerricco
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

This probably doesn't need a comment to be added to the code, but I would appreciate if you'd leave a github comment explaining this syntax.
