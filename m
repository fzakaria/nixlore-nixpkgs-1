From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 13:53:39 +0000
Message-ID: <342291.rc1761209836@nixpkgs.nixlore.dev>
In-Reply-To: <342291.rc1761128202@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev> <342291.rc1761128202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#discussion_r1761209836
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

> We will also need someone to test how MuseScore behaves on macOS with respect to Muse Sounds. For example it is possible that libMuseSamplerCoreLib on macOS does not check the executable name, then Muse Sounds should already work there and this PR will not need further adjustments. I'd like to keep this PR Linux-only.

OK That's an option, but let's write a TODO comment for that.
