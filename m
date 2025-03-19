From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.0-rc3 -> 20.1.1
Date: Wed, 19 Mar 2025 17:42:10 +0000
Message-ID: <387155.rc2003910920@nixpkgs.nixlore.dev>
In-Reply-To: <387155.rc2003593701@nixpkgs.nixlore.dev>
References: <387155@nixpkgs.nixlore.dev> <387155.rc2003593701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387155#discussion_r2003910920
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -352,12 +352,19 @@ stdenv.mkDerivation (finalAttrs: {
>      ] ++ [
>        "-DLLVM_TABLEGEN=${buildLlvmTools.tblgen}/bin/llvm-tblgen"
>      ];
> +
> +    triple =
> +      if stdenv.hostPlatform.isDarwin && lib.versionAtLeast release_version "20" then
> +        # arch + platform would be a double, JIT tests using llc expect a triple.

Ah, I see! It's very confusing that the comment refers to this as a double, when the actual problem is that it just wants a differently formatted triple to the one in stdenv.hostPlatform.config. Could that please be clarified?
