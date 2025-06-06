From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 21:45:14 +0000
Message-ID: <414472.rc2132944092@nixpkgs.nixlore.dev>
In-Reply-To: <414472.rc2132942191@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev> <414472.rc2132942191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#discussion_r2132944092
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -78,13 +84,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Tests timeout on Darwin
> +    # `testtray` loads assets from a relative path, which we are patching to be absolute
>      lib.optionalString testSupport ''
>        substituteInPlace test/CMakeLists.txt \
>          --replace-fail 'set(noninteractive_timeout 10)' 'set(noninteractive_timeout 30)'
> +
> +      substituteInPlace test/testtray.c \
> +        --replace-warn '../test/' '${placeholder "installedTests"}/share/assets/'

Because its a test output. I believe the package shouldn't hard-fail if a test binary might not have built successfully, that is my reasoning. It should be loud enough to find if something goes wrong, but not be annoying when it breaks.
