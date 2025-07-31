From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Thu, 31 Jul 2025 02:54:47 +0000
Message-ID: <320432.rc2244236662@nixpkgs.nixlore.dev>
In-Reply-To: <320432.rc2244235010@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev> <320432.rc2244235010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#discussion_r2244236662
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -248,7 +256,16 @@ in stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ openssl ]
>      ++ optionals stdenv.isDarwin [ libiconv Security ]
> -    ++ optional (!withBundledLLVM) llvmShared;
> +    ++ optional (!withBundledLLVM) llvmShared.lib
> +    ++ optional (useLLVM && !withBundledLLVM) [

It doesn't matter that much since it gets flattened
