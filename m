From: "jonascarpay" <jonascarpay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polars: 0.20.15 -> 1.6.0
Date: Wed, 11 Sep 2024 04:49:59 +0000
Message-ID: <341145.rc1753115516@nixpkgs.nixlore.dev>
In-Reply-To: <341145.patch.1465be37d52a@nixpkgs.nixlore.dev>
References: <341145@nixpkgs.nixlore.dev> <341145.patch.1465be37d52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341145#discussion_r1753115516
X-GitHub-Login: jonascarpay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
> @@ -40,7 +40,10 @@ buildPythonPackage rec {
>      #sed -i 's/version = "0.18.0"/version = "${version}"/g' Cargo.lock
>    '';
>  
> -  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${src}/Cargo.lock";

@happysalada Is there a reason to not just depend directly on the source Cargo.lock here?
