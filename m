From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.2.0-unstable-2025-01-23 -> 2.3.0-rc
Date: Tue, 11 Mar 2025 23:58:00 +0000
Message-ID: <385289.rc1990320942@nixpkgs.nixlore.dev>
In-Reply-To: <385289.patch.2eb815ad3ed8@nixpkgs.nixlore.dev>
References: <385289@nixpkgs.nixlore.dev> <385289.patch.2eb815ad3ed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385289#discussion_r1990320942
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -174,23 +176,22 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.cmakeBool "SLIC3R_STATIC" false)
> +    (lib.cmakeBool "SLIC3R_FHS" true)
> +    (lib.cmakeFeature "SLIC3R_GTK" "3")
> +    (lib.cmakeBool "BBL_RELEASE_TO_PUBLIC" true)
> +    (lib.cmakeBool "BBL_INTERNAL_TESTING" false)
> +    (lib.cmakeBool "SLIC3R_BUILD_TESTS" false)
>      "-DCMAKE_CXX_FLAGS=-DGL_SILENCE_DEPRECATION"
>      "-DCMAKE_EXE_LINKER_FLAGS=-Wl,--no-as-needed"

```suggestion
    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DGL_SILENCE_DEPRECATION")
    (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-Wl,--no-as-needed")
```
