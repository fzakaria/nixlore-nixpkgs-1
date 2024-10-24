From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sword: fix crossbuild
Date: Thu, 24 Oct 2024 17:29:22 +0000
Message-ID: <350817.rc1815461179@nixpkgs.nixlore.dev>
In-Reply-To: <350817.rc1814556364@nixpkgs.nixlore.dev>
References: <350817@nixpkgs.nixlore.dev> <350817.rc1814556364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350817#discussion_r1815461179
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sword/package.nix b/pkgs/by-name/sw/sword/package.nix
> @@ -33,18 +57,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # script doesn't allow the final linkage to happen with autotools
> +  cmakeFlags = lib.optionals isWindows [
> +    "-DLIBSWORD_LIBRARY_TYPE=Shared"
> +    "-DCROSS_COMPILE_MINGW32=TRUE"
> +    "-DICU_CONFIG_OPTS=\"--no-verify\""
>    ];
>  
> +  CXXFLAGS =

> Is moving this under env a new requirement?

It should.

`CXXFLAGS` is not an attribute that modifies the behavior of  `mkDerivation`.
It is an environment variable that modifies the underlying behavior of GCC.

In order to separate the subjects, we put such environment variables under `env`.

>  It seems to be in the minority throughout the codebase

The Nixpkgs code base needs some serious refactoring...
