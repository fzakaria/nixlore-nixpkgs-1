From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages.bolt: add experimental bolt hook
Date: Sun, 27 Apr 2025 04:54:58 +0000
Message-ID: <375435.rc2062199165@nixpkgs.nixlore.dev>
In-Reply-To: <375435.rc2061411174@nixpkgs.nixlore.dev>
References: <375435@nixpkgs.nixlore.dev> <375435.rc2061411174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375435#discussion_r2062199165
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
> @@ -83,13 +84,20 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      mkdir -p $dev/lib
>      mv $out/lib/libLLVMBOLT*.a $dev/lib
> +
> +    mkdir -p $out/nix-support
> +    cp $setupHook $out/nix-support/setup-hook

Idk, I couldn't get the hook to appear for whatever reason.
