From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Thu, 31 Oct 2024 19:37:07 +0000
Message-ID: <352359.rc1825074594@nixpkgs.nixlore.dev>
In-Reply-To: <352359.rc1825065169@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev> <352359.rc1825065169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#discussion_r1825074594
X-GitHub-Login: ilya-fedin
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

Look at the commit changing this, it removes the patch uncommenting setting `-DTDESKTOP_DISABLE_AUTOUPDATE` on disable_autoupdate cmake option. It seemed to me it's better but if you disagree, I can remove this commit.

From a quick glance, it looks like 64gram ruined the cmake code handling the autoupdate option (perhaps by incorrectly merging upstream changes) as with the patch it required both DESKTOP_APP_DISABLE_AUTOUPDATE and disable_autoupdate cmake options while without patch it needs DESKTOP_APP_DISABLE_AUTOUPDATE cmake option + manual setting of cflag.
