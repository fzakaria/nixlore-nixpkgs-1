From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 13:05:14 +0000
Message-ID: <342291.rc1761110843@nixpkgs.nixlore.dev>
In-Reply-To: <342291.rc1761086525@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev> <342291.rc1761086525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#discussion_r1761110843
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -140,6 +140,26 @@ in stdenv'.mkDerivation (finalAttrs: {
> [...]
> +  #
> +  # wrapQtAppsHook uses wrapQtApp -> wrapProgram -> makeBinaryWrapper --inherit-argv0
> +  # so we disable it and explicitly use makeQtWrapper.
> +  dontWrapQtApps = stdenv.isLinux;
> +  postFixup = lib.optionalString stdenv.isLinux ''
> +    mv $out/bin/mscore $out
> +    makeQtWrapper $out/mscore $out/bin/mscore
> +  '';

`makeQtWrapper --argv0 $out/mscore` (we need argv0 to end with "/mscore") would be equivalent, but then `--argv0` is unnecessary because this is how executing programs by absolute path normally works: their argv0 is that absolute path.

Moving `$out/bin/mscore` out of `$out/bin` is necessary because both the end-user wrapper and the wrapped binary must be named `mscore`, and the wrapper should be left in `$out/bin/mscore`.
