From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Thu, 27 Mar 2025 01:51:35 +0000
Message-ID: <391942.rc2015361500@nixpkgs.nixlore.dev>
In-Reply-To: <391942.rc2008313809@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev> <391942.rc2008313809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#discussion_r2015361500
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -474,6 +474,28 @@ let
> [...]
> +        stdenv = overrideCC stdenv buildLlvmTools.clang;
> +      };
> +      flang = wrapCCWith (
> +        let
> +          inherit (buildLlvmTools.clang) libcxx;
> +        in
> +        rec {
> +          inherit libcxx;

Eugh yeah I forgot to clean this bit up. Removed the `let in`.
