From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Thu, 10 Apr 2025 12:14:29 +0000
Message-ID: <397658.rc2037205454@nixpkgs.nixlore.dev>
In-Reply-To: <397658.r2756438891@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.r2756438891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2037205454
X-GitHub-Login: doronbehar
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

Could you please use `lib.cmakeBool`? I'd recommend an approach similarly to the one used here:

https://github.com/NixOS/nixpkgs/blob/5b964e39494de6042f32f5c30762c4f9c5160c3f/pkgs/applications/radio/gnuradio/shared.nix#L59-L72

But with `lib.cmakeBool` it should be more elegant.
