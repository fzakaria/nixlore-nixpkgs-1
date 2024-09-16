From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 12:48:14 +0000
Message-ID: <342291.rc1761085170@nixpkgs.nixlore.dev>
In-Reply-To: <342291.patch.3fc425d7fcc5@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev> <342291.patch.3fc425d7fcc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#discussion_r1761085170
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -140,6 +140,26 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> +  #    the target of /self/proc/exe, which in Nixpkgs was "{...}/.mscore-wrapped"
> +  #
> +  # In order to achieve (2) we install the final binary as $out/mscore, and
> +  # in order to achieve (1) we use makeWrapper without --inherit-argv0.
> +  #
> +  # wrapQtAppsHook uses wrapQtApp -> wrapProgram -> makeBinaryWrapper --inherit-argv0
> +  # so we disable it and explicitly use makeQtWrapper.
> +  dontWrapQtApps = stdenv.isLinux;

Why is it an issue to wrapQtApps on non linux systems? Again please.
