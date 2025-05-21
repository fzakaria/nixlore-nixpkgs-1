From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepcb: 1.2.0 -> 1.3.0
Date: Wed, 21 May 2025 14:03:25 +0000
Message-ID: <408534.rc2100384186@nixpkgs.nixlore.dev>
In-Reply-To: <408534.rc2099726607@nixpkgs.nixlore.dev>
References: <408534@nixpkgs.nixlore.dev> <408534.rc2099726607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408534#discussion_r2100384186
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
> @@ -32,9 +35,18 @@ stdenv.mkDerivation rec {
> [...]
> +    rustPlatform.cargoSetupHook
> +    cargo
> +    rustc
>    ];
>    buildInputs = [ qtbase ];
>  
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock;

Sure, done.
