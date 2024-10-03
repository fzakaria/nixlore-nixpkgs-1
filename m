From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:50:33 +0000
Message-ID: <346043.rc1786264787@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.3e5acdacdd54@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.3e5acdacdd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786264787
X-GitHub-Login: emilazy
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

Is this something we should report upstream? An in‐code comment might be nice either way.
