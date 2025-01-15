From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: unpin LLVM17; darwin cleanup
Date: Wed, 15 Jan 2025 02:03:02 +0000
Message-ID: <371721.rc1915849587@nixpkgs.nixlore.dev>
In-Reply-To: <371721.patch.a85713897060@nixpkgs.nixlore.dev>
References: <371721@nixpkgs.nixlore.dev> <371721.patch.a85713897060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371721#discussion_r1915849587
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -65,7 +56,7 @@ stdenv'.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      cmake
> -    llvmPackages.llvm
> +    llvm

This is a little odd; does it use LLVM tools at build time even on GCC platforms?
