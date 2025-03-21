From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Fri, 21 Mar 2025 20:49:42 +0000
Message-ID: <391942.rc2008313809@nixpkgs.nixlore.dev>
In-Reply-To: <391942.patch.11f9ea159871@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev> <391942.patch.11f9ea159871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#discussion_r2008313809
X-GitHub-Login: RossComputerGuy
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

The `let in` and `rec` here doesn't look great. Is that really necessary?
