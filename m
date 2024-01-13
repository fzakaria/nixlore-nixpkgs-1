From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geopard: de-vendor Cargo.lock
Date: Sat, 13 Jan 2024 03:06:40 +0000
Message-ID: <280642.rc1451129140@nixpkgs.nixlore.dev>
In-Reply-To: <280642.rc1451121144@nixpkgs.nixlore.dev>
References: <280642@nixpkgs.nixlore.dev> <280642.rc1451121144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280642#discussion_r1451129140
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geopard/package.nix b/pkgs/by-name/ge/geopard/package.nix
> @@ -31,8 +31,9 @@ stdenv.mkDerivation rec {
>      hash = "sha256-elHxtFEGkdhEPHxuJtcMYwWnvo6vDaHiOyN51EOzym0=";
>    };
>  
> -  cargoDeps = rustPlatform.importCargoLock {
> -    lockFile = ./Cargo.lock;
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;

thanks ! good to know
