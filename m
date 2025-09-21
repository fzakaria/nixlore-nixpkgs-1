From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Sun, 21 Sep 2025 13:21:03 +0000
Message-ID: <401281.rc2366228339@nixpkgs.nixlore.dev>
In-Reply-To: <401281.patch.ecc86b38f6da@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.patch.ecc86b38f6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2366228339
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -100,7 +102,13 @@
> [...]
>            "linker" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
>            "rustflags" = [ ${
> -            lib.optionalString (!stdenv.hostPlatform.isx86_32) ''"-Cforce-frame-pointers=yes"''
> +            lib.concatStringsSep ", " (
> +              [
> +                ''"--remap-path-prefix"''
> +                ''"@BUILD_TOP@=/build"''
> +              ]

Could we put this in build.rustflags and avoid having to repeat it?
