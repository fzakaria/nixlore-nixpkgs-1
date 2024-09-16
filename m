From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 13:54:14 +0000
Message-ID: <342291.rc1761210925@nixpkgs.nixlore.dev>
In-Reply-To: <342291.rc1761128202@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev> <342291.rc1761128202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#discussion_r1761210925
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -140,6 +140,27 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> +  #
> +  # In order to achieve (2) we install the final binary as $out/libexec/mscore, and
> +  # in order to achieve (1) we use makeWrapper without --inherit-argv0.
> +  #
> +  # wrapQtAppsHook uses wrapQtApp -> wrapProgram -> makeBinaryWrapper --inherit-argv0
> +  # so we disable it and explicitly use makeQtWrapper.
> +  dontWrapQtApps = stdenv.isLinux;
> +  postFixup = lib.optionalString stdenv.isLinux ''

In the meantime the 4.4.2 build of musescore on Darwin ~~seems to go on well~~ is OK (it was probably an upstream regression in 4.4.1).
