From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Wed, 14 May 2025 08:03:29 +0000
Message-ID: <406531.rc2088327680@nixpkgs.nixlore.dev>
In-Reply-To: <406531.rc2087728541@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev> <406531.rc2087728541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#discussion_r2088327680
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/backendStdenv.nix b/pkgs/development/cuda-modules/packages/backendStdenv.nix
> @@ -1,32 +1,154 @@
> [...]
> +          passthruExtra.hasJetsonCudaCapability
> +          -> passthruExtra.requestedJetsonCudaCapabilities == passthruExtra.cudaCapabilities;
> +      }
> +    ];
>  
> -lib.extendDerivation assertCondition passthruExtra cudaStdenv
> +  assertCondition = addErrorContext "while evaluating ${mkVersionedName "cudaPackages" cudaMajorMinorVersion}.backendStdenv" (
> +    _evaluateAssertions assertions

Thank you! It's a result of getting mega-frustrated with evaluation errors lmao
