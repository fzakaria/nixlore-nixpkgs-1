From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Tue, 12 Mar 2024 12:59:23 +0000
Message-ID: <292872.rc1521421990@nixpkgs.nixlore.dev>
In-Reply-To: <292872.rc1521414122@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev> <292872.rc1521414122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#discussion_r1521421990
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/morph-browser/default.nix b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
> @@ -56,9 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # Don't use absolute paths in desktop file
> +    # We normally don't want to use absolute paths in desktop file, but this one is special
> +    # There appears to be some issue in lomiri-app-launch's lookup of relative Icon entries (while lomiri is starting up?)
> +    # that makes the session segfault.
> +    # As a compromise, hardcode /run/current-system
>      substituteInPlace src/app/webbrowser/morph-browser.desktop.in.in \
> -      --replace 'Icon=@CMAKE_INSTALL_FULL_DATADIR@/morph-browser/morph-browser.svg' 'Icon=morph-browser' \
> +      --replace 'Icon=@CMAKE_INSTALL_FULL_DATADIR@/morph-browser/morph-browser.svg' 'Icon=/run/current-system/sw/share/icons/hicolor/scalable/apps/morph-browser.svg' \

I was told that we don't want to refer to `$out` in desktop files, because some environments may copy them to separate locations and the path references would become stale. I.e., I think Pantheon made a `~/.config/autostart/` with copies of various desktop files.
