From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Thu, 31 Oct 2024 19:39:12 +0000
Message-ID: <352359.rc1825076635@nixpkgs.nixlore.dev>
In-Reply-To: <352359.rc1825065169@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev> <352359.rc1825065169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#discussion_r1825076635
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
> @@ -19,19 +18,14 @@ telegram-desktop.overrideAttrs (old: rec {
> [...]
> -
>    cmakeFlags = (old.cmakeFlags or []) ++ [
>      (lib.cmakeBool "DESKTOP_APP_DISABLE_AUTOUPDATE" true)
> -    (lib.cmakeBool "disable_autoupdate" true)
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = toString ((lib.splitString " " (old.env.NIX_CFLAGS_COMPILE or "")) ++ [
> +    "-DTDESKTOP_DISABLE_AUTOUPDATE"

NIX_CFLAGS_COMPILE is a sledgehammer, I'd prefer stick with the patch.
