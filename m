From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: 1.5.0 -> 1.7.1
Date: Sat, 24 Feb 2024 17:31:56 +0000
Message-ID: <291177.rc1501650258@nixpkgs.nixlore.dev>
In-Reply-To: <291177.patch.40be4427ba62@nixpkgs.nixlore.dev>
References: <291177@nixpkgs.nixlore.dev> <291177.patch.40be4427ba62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291177#discussion_r1501650258
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/opentoonz/default.nix b/pkgs/applications/graphics/opentoonz/default.nix
> @@ -38,6 +68,7 @@ in stdenv.mkDerivation rec {
>    cmakeFlags = [
>      "-DTIFF_INCLUDE_DIR=${libtiff.dev}/include"
>      "-DTIFF_LIBRARY=${libtiff.out}/lib/libtiff.so"
> +    "-DCMAKE_SKIP_BUILD_RPATH=ON"

```suggestion
    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
```
