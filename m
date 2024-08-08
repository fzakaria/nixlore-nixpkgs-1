From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.compiler-rt: disable building `ctx_profile` when build sanitizers are disabled
Date: Thu, 08 Aug 2024 02:34:03 +0000
Message-ID: <332918.rc1708458937@nixpkgs.nixlore.dev>
In-Reply-To: <332918.patch.d390ce7dfa45@nixpkgs.nixlore.dev>
References: <332918@nixpkgs.nixlore.dev> <332918.patch.d390ce7dfa45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332918#discussion_r1708458937
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -131,6 +132,8 @@ stdenv.mkDerivation ({
>      "-DCOMPILER_RT_ENABLE_IOS=OFF"
>    ]) ++ lib.optionals (lib.versionAtLeast version "19" && stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13") [
>      "-DSANITIZER_MIN_OSX_VERSION=10.10"
> +  ]  ++ lib.optionals (noSanitizers && lib.versionAtLeast release_version "20") [

Should be at least 19 since [this build](https://hydra.nixos.org/build/268346779) fails.
