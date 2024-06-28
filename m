From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: init at 0.1.18
Date: Fri, 28 Jun 2024 10:42:02 +0000
Message-ID: <319008.rc1658497817@nixpkgs.nixlore.dev>
In-Reply-To: <319008.rc1657246830@nixpkgs.nixlore.dev>
References: <319008@nixpkgs.nixlore.dev> <319008.rc1657246830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319008#discussion_r1658497817
X-GitHub-Login: SomeoneSerge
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

If mistral's support for backends is exclusive (only one allowed at a time) let's keep your current solution
