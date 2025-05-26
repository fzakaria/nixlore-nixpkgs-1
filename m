From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Mon, 26 May 2025 07:57:05 +0000
Message-ID: <390706.rc2106776458@nixpkgs.nixlore.dev>
In-Reply-To: <390706.rc2106328342@nixpkgs.nixlore.dev>
References: <390706@nixpkgs.nixlore.dev> <390706.rc2106328342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706#discussion_r2106776458
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -151,23 +157,21 @@ stdenv.mkDerivation rec {
> [...]
>      ]
> -    ++ lib.optional (
> -      (!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)
> -    ) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        # fatal error: module map file '/nix/store/<hash>-Libsystem-osx-10.12.6/include/module.modulemap' not found
>        # fatal error: could not build module '_Builtin_intrinsics'
> +      "-DCMAKE_OSX_SYSROOT=/tmp" # random path to not trigger automatic detection in SetUpMacOS.cmake

I have found an alternative solution without introducing this `CMAKE_OSX_SYSROOT` variable. I needed to backport a commit that was problematic for nixpkgs, because it introduced usage of the `xcrun` executable from xcode:
https://github.com/root-project/root/commit/6bd0dba
