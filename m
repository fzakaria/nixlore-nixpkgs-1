From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:17:43 +0000
Message-ID: <365057.rc1927914237@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927914237
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
> @@ -198,7 +198,7 @@ let
>      ninjaFlags = [ "docs-clang-man" ];
>    }))
>    // (lib.optionalAttrs (lib.versionAtLeast release_version "15") {
> -    env = lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform && !stdenv.hostPlatform.useLLVM) {
> +    env = lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform && stdenv.hostPlatform.cc != "clang" && !stdenv.hostPlatform.isDarwin) {

Presumably this should not actually exclude Darwin from turning off a GCC warning option?
