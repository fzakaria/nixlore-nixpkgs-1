From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.flax: dependencies and tests check up
Date: Wed, 08 Nov 2023 19:58:12 +0000
Message-ID: <266239.rc1387136965@nixpkgs.nixlore.dev>
In-Reply-To: <266239.rc1387029714@nixpkgs.nixlore.dev>
References: <266239@nixpkgs.nixlore.dev> <266239.rc1387029714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266239#discussion_r1387136965
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -37,24 +40,27 @@ buildPythonPackage rec {
> [...]
> -    matplotlib
>      msgpack
>      numpy
>      optax
> +    pyyaml
>      rich
>      tensorstore
> +    typing-extensions

I added them because they were mentioned in the `pryproject.toml`.
They might not be necessary for the test suite to complete without error but they might be required for certain usage of `flax`.

Actually, I don't know what is the recommended approach for packaging python libraries in nixpkgs:
- Trusting the upstream dependency list and including as many of the said-to-be required packages to the derivation;
- or having the `propagatedBuildInputs` be as limited as possible (so that the package builds fine and the tests succeed).

@K900 @dotlambda @SuperSandro2000 what do you think about that ?
