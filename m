From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Sun, 02 Feb 2025 13:44:34 +0000
Message-ID: <375449.rc1938495771@nixpkgs.nixlore.dev>
In-Reply-To: <375449.patch.afc3d4a3d324@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev> <375449.patch.afc3d4a3d324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#discussion_r1938495771
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -59,34 +47,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DENABLE_BENCHMARKS=OFF"
> -  ];
> -
> -  env.NIX_CFLAGS_COMPILE = toString [
> -    # Needed for date submodule with GCC 12 https://github.com/HowardHinnant/date/issues/750
> -    "-Wno-error=stringop-overflow"
> +    "-DENABLE_SINGLE_FILES_WERROR=OFF"
> +    "-DPREFER_EXTERNAL_DEPS=ON"

```suggestion
    (lib.cmakeBool "ENABLE_SINGLE_FILES_WERROR" false)
    (lib.cmakeBool "PREFER_EXTERNAL_DEPS" true)
```
