From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 14:02:51 +0000
Message-ID: <367695.rc1981468655@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981468655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
> @@ -195,24 +239,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace CMakeLists.txt \
> -      --replace "unpack_db(\"\''${CMAKE_SOURCE_DIR}/src/kernels/\''${FILE_NAME}.kdb.bz2\")" "" \
> -      --replace "MIOPEN_HIP_COMPILER MATCHES \".*clang\\\\+\\\\+$\"" "true" \
> -      --replace "set(MIOPEN_TIDY_ERRORS ALL)" "" # error: missing required key 'key'
> +    patchShebangs test src/composable_kernel fin utils install_deps.cmake
>  
>      substituteInPlace test/gtest/CMakeLists.txt \
>        --replace "include(googletest)" ""

```suggestion
      --replace-fail "include(googletest)" ""
```
