From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_gcc:_gcc=5F13_=E2=86=92_gcc=5F14?=
Date: Wed, 11 Sep 2024 16:25:40 +0000
Message-ID: <340612.rc1755133124@nixpkgs.nixlore.dev>
In-Reply-To: <340612.rc1754769029@nixpkgs.nixlore.dev>
References: <340612@nixpkgs.nixlore.dev> <340612.rc1754769029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340612#discussion_r1755133124
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
> @@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
>      "-DGEN_FILES=off"
>    ];
>  
> +  env = lib.optionalAttrs stdenv.cc.isGNU {
> +    NIX_CFLAGS_COMPILE = "-Wno-error=calloc-transposed-args";

AFAIK this should only affect `mbedtls_2`, not `mbedtls` (v3). This issue has already been fixed for mbedtls v3: https://github.com/Mbed-TLS/mbedtls/pull/8751, but the fix wasn't backported to v2.

IMO the cleanest solution would be to apply that patch manually for v2, and leave v3 unchanged. It's unlikely that this patch will cause conflicts for v2 in the future since that branch only receives bugfixes/maintenance updates.
```nix
# pkgs/development/libraries/mbedtls/2.nix
{ callPackage
, fetchpatch
}:

callPackage ./generic.nix {
  version = "2.28.9";
  hash = "sha256-/Bm05CvS9t7WSh4qoMconCaD7frlmA/H9YDyJOuGuFE=";

  patches = [
    (fetchpatch {
      name = "gcc14-fix-calloc-argument-list.patch";
      url = "https://github.com/Mbed-TLS/mbedtls/commit/da2a33de0f2d0f7f179220d1a92f788d1459c3e3.patch";
      hash = "sha256-iKi1G0UDM2TlmVnSR8lRAkcQHnz7SQzJNQ3z2hAwZnw=";
    })
  ];
}
```
