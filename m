From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libblake3: split dev outputs from runtime
Date: Wed, 18 Jun 2025 14:35:30 +0000
Message-ID: <417077.rc2154779234@nixpkgs.nixlore.dev>
In-Reply-To: <417077.rc2149320973@nixpkgs.nixlore.dev>
References: <417077@nixpkgs.nixlore.dev> <417077.rc2149320973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417077#discussion_r2154779234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/modular/src/libutil/package.nix b/pkgs/tools/package-management/nix/modular/src/libutil/package.nix
> @@ -23,12 +24,14 @@ mkMesonLibrary (finalAttrs: {
> [...]
> +
>    buildInputs =
>      [
>        brotli
>      ]
>      ++ lib.optional (lib.versionAtLeast version "2.27") [
> -      libblake3
> +      (lib.getDev libblake3)

```
nix-util> Project version: 2.29.0+4
nix-util> C++ compiler for the host machine: g++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20250322")
nix-util> C++ linker for the host machine: g++ ld.gold 2.44
nix-util> Host machine cpu family: x86_64
nix-util> Host machine cpu: x86_64
nix-util> Checking for function "posix_fallocate" : YES
nix-util> Found pkg-config: YES (/nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
nix-util> Run-time dependency libblake3 found: NO (tried pkgconfig)
nix-util>
nix-util> meson.build:51:9: ERROR: Dependency "libblake3" not found, tried pkgconfig
nix-util>
nix-util> A full log can be found at /build/source-patched-source/src/libutil/build/meson-logs/meson-log.txt
```
```
Pkg-config binary for host machine specified from cross file, native file, or env var as ['pkg-config']
Found pkg-config: YES (/nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Determining dependency 'libblake3' with pkg-config executable '/nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2/bin/pkg-config'
env[PKG_CONFIG_PATH]: /nix/store/slqvy0fgnwmvaq3bxmrvqclph8x909i2-brotli-1.1.0-dev/lib/pkgconfig:/nix/store/f8n0pjndsxh76x7sv9n5x397rlrgx24p-libsodium-1.0.20-dev/lib/pkgconfig:/nix/store/kcgqglb4iax0zh5jlrxmjdik93wlgsrq-openssl-3.4.1-dev/lib/pkgconfig:/nix/store/fdnys4hjcm28i40b7gxi2whzkvfbhjjm-libcpuid-0.8.0/lib/pkgconfig:/nix/store/ibddcadr5ilcrv6kvwrjr37qj2mgih6n-boost-1.87.0-dev/lib/pkgconfig:/nix/store/8kyckzscivn03liyw8fwx93lm3h21z9c-libarchive-3.7.8-dev/lib/pkgconfig:/nix/store/d003f74y8hj2xw9gw480nb54vq99h5r3-attr-2.5.2-dev/lib/pkgconfig:/nix/store/rrgb780yg822kwc779qrxhk60nmj8f6q-acl-2.3.2-dev/lib/pkgconfig:/nix/store/l6wng97amh2h2saa5dpvbx5gavjv95r4-nlohmann_json-3.11.3/share/pkgconfig
env[PKG_CONFIG]: /nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2/bin/pkg-config
-----------
Called: `/nix/store/2crk9xnq5x9v7yf0r2nwkgj8qsmxr4ly-pkg-config-wrapper-0.29.2/bin/pkg-config --modversion libblake3` -> 1
stderr:
Package libblake3 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libblake3.pc'
to the PKG_CONFIG_PATH environment variable
No package 'libblake3' found
-----------
Run-time dependency libblake3 found: NO (tried pkgconfig)

meson.build:51:9: ERROR: Dependency "libblake3" not found, tried pkgconfig
```

No idea why it is missing from PKG_CONFIG_PATH.
