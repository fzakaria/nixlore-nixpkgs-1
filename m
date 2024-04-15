From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make inputDerivation never fixed-output
Date: Mon, 15 Apr 2024 11:10:18 +0000
Message-ID: <304213.rc1565606261@nixpkgs.nixlore.dev>
In-Reply-To: <304213.patch.78945a827cc5@nixpkgs.nixlore.dev>
References: <304213@nixpkgs.nixlore.dev> <304213.patch.78945a827cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304213#discussion_r1565606261
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -574,6 +574,12 @@ let
>          "The ‘env’ attribute set can only contain derivation, string, boolean or integer attributes. The ‘${n}’ attribute is of type ${builtins.typeOf v}."; v)
>        env;
>  
> +  # Fixed-output derivations may not reference other paths, which means that
> +  # for a fixed-output derivation, the corresponding inputDerivation should
> +  # *not* be fixed-output. To achieve this we simply delete the attributes that
> +  # would make it fixed-output.

Also it'd be impractical, having to specify a hash for something that's meant to be derived and configuration-dependent (e.g. `system`).
