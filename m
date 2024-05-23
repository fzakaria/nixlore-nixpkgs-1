From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] justStaticExecutables: Forbid references to GHC
Date: Thu, 23 May 2024 19:03:07 +0000
Message-ID: <304352.rc1612179296@nixpkgs.nixlore.dev>
In-Reply-To: <304352.rc1611294291@nixpkgs.nixlore.dev>
References: <304352@nixpkgs.nixlore.dev> <304352.rc1611294291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304352#discussion_r1612179296
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -645,9 +667,17 @@ stdenv.mkDerivation ({
> [...]
> +      then [ghc]
> +      else []
> +    );
> +
>    passthru = passthru // rec {
>  
> -    inherit pname version;
> +    inherit pname version disallowGhcReference;

So that other derivations or Nix code can introspect it. It might be useful, especially for debugging.
