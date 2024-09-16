From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 13:08:47 +0000
Message-ID: <342291.rc1761116428@nixpkgs.nixlore.dev>
In-Reply-To: <342291.rc1761085170@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev> <342291.rc1761085170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#discussion_r1761116428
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

> macOS needs wrapQtAppsHook for the same reason Linux does: Qt has to find its plugins with the help of QT_PLUGIN_PATH and NIXPKGS_QT6_QML_IMPORT_PATH environment variables.

That's what I thought, otherwise `wrapQtAppsHook` would have been set to `null` on Darwin platforms.
