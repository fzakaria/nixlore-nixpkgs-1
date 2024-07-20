From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Sat, 20 Jul 2024 14:56:32 +0000
Message-ID: <328247.rc1685461496@nixpkgs.nixlore.dev>
In-Reply-To: <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1685461496
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -30,33 +29,20 @@ let
> [...]
> -    ++ lib.optionals (!cudaSupport) [
> -      # openai-triton wants to get ptxas version even if ptxas is not
> -      # used, resulting in ptxas not found error.
> -      ./0001-ptxas-disable-version-key-for-non-cuda-targets.patch
> -    ];
> +  # openai-triton wants to get ptxas version even if ptxas is not
> +  # used, resulting in ptxas not found error.
> +  patches = lib.optional (!cudaSupport) ./0000-ptxas-disable-version-key-for-non-cuda-targets.patch;

- [ ] https://github.com/NixOS/nixpkgs/pull/328247/files#r1685461168
- [ ] `optional` -> `optionals`
