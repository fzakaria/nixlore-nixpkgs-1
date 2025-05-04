From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Sun, 04 May 2025 08:43:45 +0000
Message-ID: <403805.rc2072557841@nixpkgs.nixlore.dev>
In-Reply-To: <403805.rc2072342193@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev> <403805.rc2072342193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#discussion_r2072557841
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
> @@ -30,29 +34,33 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # We need to specify x86_64/aarch and linux/osx
>    buildPhase =
>      if stdenv.hostPlatform.isDarwin then
>        ''
> -        make -f Bootstrap.mak osx
> +        make PREMAKE_OPTS="--zlib-src=none" \
> +             PLATFORM=${if stdenv.hostPlatform.isx86_64 then "x86" else "ARM64"} \

The `buildPlatform` is misleading since it seems to imply that it's the platform of the build machine, not of host. I would name it something like `hostArch`. Also it needs to be only defined for the `buildPhase` not for the entire derivation.
