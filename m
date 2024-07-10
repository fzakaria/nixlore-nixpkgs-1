From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: relax deps, add cuda stdenv
Date: Wed, 10 Jul 2024 18:46:43 +0000
Message-ID: <326145.rc1672786573@nixpkgs.nixlore.dev>
In-Reply-To: <326145.patch.23beb40a0d68@nixpkgs.nixlore.dev>
References: <326145@nixpkgs.nixlore.dev> <326145.patch.23beb40a0d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326145#discussion_r1672786573
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -52,25 +52,24 @@ buildPythonPackage rec {
> [...]
> -        --replace "torch==2.1.2" "torch == 2.2.1"
> +        --replace "torch==2.1.2" "torch"
>        substituteInPlace pyproject.toml \
> -        --replace "torch == 2.1.2" "torch == 2.2.1"
> +        --replace "torch == 2.1.2" "torch"
>        substituteInPlace requirements.txt \
> -        --replace "torch == 2.1.2" "torch == 2.2.1"
> +        --replace "torch == 2.1.2" "torch"

This would have to updated with every version. I still wonder what's wrong with `pythonRelaxDeps`, but if it still doesn't work maybe we we just switch to sed with a regular expression... 😞
