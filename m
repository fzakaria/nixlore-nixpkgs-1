From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Sat, 20 Jul 2024 15:19:39 +0000
Message-ID: <328247.rc1685467761@nixpkgs.nixlore.dev>
In-Reply-To: <328247.rc1685461496@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.rc1685461496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1685467761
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

Not a hill I'd die on, but people make the mistake of `optional c [x]` often enough I think we should just default to `optionals c [ x ]` instead (context: pypi is a mess, and pytorch already went through a pypi-related supply chain attack; I don't want to sign off on the hashes I can't easily verify)
