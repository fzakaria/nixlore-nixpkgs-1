From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.compiler-rt: disable building `ctx_profile` when build sanitizers are disabled
Date: Wed, 07 Aug 2024 07:55:15 +0000
Message-ID: <332918.rc1706554879@nixpkgs.nixlore.dev>
In-Reply-To: <332918.rc1706508039@nixpkgs.nixlore.dev>
References: <332918@nixpkgs.nixlore.dev> <332918.rc1706508039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332918#discussion_r1706554879
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -131,6 +131,8 @@ stdenv.mkDerivation ({
>      "-DCOMPILER_RT_ENABLE_IOS=OFF"
>    ]) ++ lib.optionals (lib.versionAtLeast version "19" && stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13") [
>      "-DSANITIZER_MIN_OSX_VERSION=10.10"
> +  ]  ++ lib.optionals (!haveLibc || bareMetal || isMusl || isDarwinStatic && lib.versionAtLeast release_version "20") [

Does [this force-push](https://github.com/NixOS/nixpkgs/commit/0cabdde1cea306c99fcc68aa10294ac370443bda) properly address this?
