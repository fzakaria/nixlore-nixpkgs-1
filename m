From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Wed, 23 Apr 2025 09:33:20 +0000
Message-ID: <397658.rc2055656179@nixpkgs.nixlore.dev>
In-Reply-To: <397658.rc2037205454@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.rc2037205454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2055656179
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -71,7 +77,13 @@ stdenv.mkDerivation rec {
> [...]
> -    ];
> +    ]
> +    ++ lib.optional (!enableCvode) "-DBUILD_CVODE=OFF"
> +    ++ lib.optional (!enableCvodes) "-DBUILD_CVODES=OFF"
> +    ++ lib.optional (!enableArkode) "-DBUILD_ARKODE=OFF"
> +    ++ lib.optional (!enableIda) "-DBUILD_IDA=OFF"
> +    ++ lib.optional (!enableIdas) "-DBUILD_IDAS=OFF"
> +    ++ lib.optional (!enableKinsol) "-DBUILD_KINSOL=OFF";

It is indeed. Fixed.
