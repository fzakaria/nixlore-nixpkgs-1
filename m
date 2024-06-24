From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcl: fix visibility of CLASSPATH
Date: Mon, 24 Jun 2024 22:55:30 +0000
Message-ID: <321645.rc1651738141@nixpkgs.nixlore.dev>
In-Reply-To: <321645.rc1649538171@nixpkgs.nixlore.dev>
References: <321645@nixpkgs.nixlore.dev> <321645.rc1649538171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321645#discussion_r1651738141
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/abcl/default.nix b/pkgs/development/compilers/abcl/default.nix
> @@ -36,31 +37,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>      runHook postInstall
>    '';
>  
>    passthru.updateScript = ./update.sh;
>  
> +  # Make sure cffi loads. It requires JNA.
> +  passthru.tests.cffi = pkgs.abcl.pkgs.cffi;

hmm yup - we need to add pkgs, withPackages in passthru instead of with wrapLisp in all-packages.nix. Previously I didn't know how to do that, but now with finalAttrs, it should work. However it can be another PR
