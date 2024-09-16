From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Mon, 16 Sep 2024 13:16:15 +0000
Message-ID: <342291.rc1761128202@nixpkgs.nixlore.dev>
In-Reply-To: <342291.patch.3fc425d7fcc5@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev> <342291.patch.3fc425d7fcc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#discussion_r1761128202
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

Didn't we agree that this should be done for Darwin as well?

```suggestion
  dontWrapQtApps = true;
  postFixup = ''
```

We need to check somehow though if a similar action needs to be done in `$out/Applications`. I have access to the Darwin build box at `darwin-build-box.nix-community.org` but apparently musescore is broken on Darwin since the last build:

https://cache.nixos.org/log/28xjqwnby06ihpjqc0yq8alnqprai8p2-musescore-4.4.1.drv

https://hydra.nixos.org/build/272681576
