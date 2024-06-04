From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] buildPackages.rustc: fix cross
Date: Tue, 04 Jun 2024 13:47:20 +0000
Message-ID: <317179.rc1626051416@nixpkgs.nixlore.dev>
In-Reply-To: <317179.rc1626049925@nixpkgs.nixlore.dev>
References: <317179@nixpkgs.nixlore.dev> <317179.rc1626049925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317179#discussion_r1626051416
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -139,6 +139,8 @@ in stdenv.mkDerivation (finalAttrs: {
>      "${setBuild}.llvm-config=${llvmSharedForBuild.dev}/bin/llvm-config"
>      "${setHost}.llvm-config=${llvmSharedForHost.dev}/bin/llvm-config"
>      "${setTarget}.llvm-config=${llvmSharedForTarget.dev}/bin/llvm-config"
> +  ] ++ optionals fastCross [
> +    "--disable-llvm-bitcode-linker"

Some comment in the code would be nice to have because it's not obvious why we are doing this.
