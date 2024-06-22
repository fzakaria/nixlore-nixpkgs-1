From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcl: fix visibility of CLASSPATH
Date: Sat, 22 Jun 2024 02:51:29 +0000
Message-ID: <321645.rc1649538171@nixpkgs.nixlore.dev>
In-Reply-To: <321645.patch.993ce594b52b@nixpkgs.nixlore.dev>
References: <321645@nixpkgs.nixlore.dev> <321645.patch.993ce594b52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321645#discussion_r1649538171
X-GitHub-Login: eclairevoyant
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

though I've no idea what `abcl.pkgs` is here, this looks massively wrong due to #312345
