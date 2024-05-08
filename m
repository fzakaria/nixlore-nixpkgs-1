From: "bnlrnz" <bnlrnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.39.1 -> 0.40.0; hyprwayland-scanner: init at 0.3.4
Date: Wed, 08 May 2024 12:56:48 +0000
Message-ID: <309075.rc1593987493@nixpkgs.nixlore.dev>
In-Reply-To: <309075.patch.23d1b8e4fece@nixpkgs.nixlore.dev>
References: <309075@nixpkgs.nixlore.dev> <309075.patch.23d1b8e4fece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309075#discussion_r1593987493
X-GitHub-Login: bnlrnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -72,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace "@HASH@" '${finalAttrs.src.rev}' \
>        --replace "@BRANCH@" "" \
>        --replace "@MESSAGE@" "" \
> -      --replace "@DATE@" "2024-04-16" \
> +      --replace "@DATE@" "2024-05-04" \
>        --replace "@TAG@" "" \
>        --replace "@DIRTY@" ""

There is a new @COMMITS@ placeholder in version.c.in. That should be replaced by something sensible, like an empty string "".
Otherwise `hyprctl version -j` will produce a corrupted JSON string, which could break other things trying to parse the hyprland version from there.
