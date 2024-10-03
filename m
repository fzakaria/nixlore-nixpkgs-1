From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:35:08 +0000
Message-ID: <346043.rc1786910128@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786264787@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786264787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786910128
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -136,6 +136,8 @@ stdenv.mkDerivation ({
>      "-DCOMPILER_RT_OS_DIR=baremetal"
>    ] ++ lib.optionals (stdenv.hostPlatform.isDarwin) (lib.optionals (lib.versionAtLeast release_version "16") [
>      "-DCMAKE_LIPO=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}lipo"
> +  ] ++ lib.optionals (!haveLibcxx) [
> +    "-DCOMPILER_RT_HAS_G_FLAG=ON"

I don’t know whether we’re bootstrapping this the way upstream expects. The goal with these changes is to take advantage of how the LLVM derivation is written in nixpkgs instead of having a bunch of overrides micromanaging the process in the stdenv bootstrap (and then having to fix things LLVM-side anyway for cross-compilation).
