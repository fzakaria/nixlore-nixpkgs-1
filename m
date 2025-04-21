From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmedge: Fix use supported llvm version by the project
Date: Mon, 21 Apr 2025 18:07:38 +0000
Message-ID: <397043.rc2052794989@nixpkgs.nixlore.dev>
In-Reply-To: <397043.rc2051594764@nixpkgs.nixlore.dev>
References: <397043@nixpkgs.nixlore.dev> <397043.rc2051594764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397043#discussion_r2052794989
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
> @@ -12,7 +12,10 @@
>    testers,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  llvmPackages = llvmPackages_17;

The second push is maybe a bit overly verbose, but thanks!
