From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: pin to 20.*
Date: Fri, 11 Jul 2025 06:55:37 +0000
Message-ID: <424175.rc2199808604@nixpkgs.nixlore.dev>
In-Reply-To: <424175.patch.7a074ae5e719@nixpkgs.nixlore.dev>
References: <424175@nixpkgs.nixlore.dev> <424175.patch.7a074ae5e719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424175#discussion_r2199808604
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -505,11 +505,21 @@ builtins.intersectAttrs super {
> [...]
> +  llvm-ffi =
> +    let
> +      latestLlvmVersion = 20;
> +    in
> +    lib.warnIf (pkgs ? "llvmPackages_${toString (latestLlvmVersion + 1)}")
> +      "haskellPackages.llvm-ffi: LLVM ${
> +        toString (latestLlvmVersion + 1)
> +      } is available in Nixpkgs, consider updating."

That's nice!
