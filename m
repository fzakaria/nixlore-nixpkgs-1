From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: 1.4.1 -> 1.5.3
Date: Wed, 21 Feb 2024 15:48:38 +0000
Message-ID: <290450.rc1497822073@nixpkgs.nixlore.dev>
In-Reply-To: <290450.patch.cff72f4b32b9@nixpkgs.nixlore.dev>
References: <290450@nixpkgs.nixlore.dev> <290450.patch.cff72f4b32b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290450#discussion_r1497822073
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/biome/default.nix b/pkgs/development/tools/biome/default.nix
> @@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
>    ];
>  
>    cargoBuildFlags = [ "-p=biome_cli" ];
> -  cargoTestFlags = cargoBuildFlags;
> +  cargoTestFlags = cargoBuildFlags ++ [ "-- --skip=diagnostics::test::termination_diagnostic_size" ];

Please add a Comment to remove this with the next update.
