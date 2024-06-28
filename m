From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Fri, 28 Jun 2024 06:25:59 +0000
Message-ID: <319008.rc1658218303@nixpkgs.nixlore.dev>
In-Reply-To: <319008.rc1657246830@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev> <319008.rc1657246830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#discussion_r1658218303
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +      darwin.apple_sdk.frameworks.MetalPerformanceShaders
> +      darwin.apple_sdk.frameworks.Security
> +    ];
> +
> +  cargoBuildFlags =
> +    lib.optionals cudaAccel [ "--features=cuda" ]
> +    ++ lib.optionals mklAccel [ "--features=mkl" ]
> +    ++ lib.optionals stdenv.isDarwin [ "--features=metal" ];

> Should I just get rid of the `accel` parameter and simply rely on `xxxxSupport` similarly to what [llama-cpp does](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ll/llama-cpp/package.nix#L10) ?

What is your opinion on this @SomeoneSerge ?
