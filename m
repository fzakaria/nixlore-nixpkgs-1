From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix feature check
Date: Sat, 18 Nov 2023 06:37:24 +0000
Message-ID: <268201.rc1398109575@nixpkgs.nixlore.dev>
In-Reply-To: <268201.patch.69b2aa71ab3c@nixpkgs.nixlore.dev>
References: <268201@nixpkgs.nixlore.dev> <268201.patch.69b2aa71ab3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268201#discussion_r1398109575
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -159,6 +159,12 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "BUILD_CursesDialog" cursesUI)
>    ];
>  
> +  # `pkgsCross.musl64.cmake.override { stdenv = pkgsCross.musl64.llvmPackages_16.libcxxStdenv; }`
> +  # fails with `The C++ compiler does not support C++11 (e.g.  std::unique_ptr).`
> +  # The cause is a compiler warning `warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]`
> +  # interfering with the feature check.
> +  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) "-Wno-unused-command-line-argument";

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) "-Wno-unused-command-line-argument";
```
