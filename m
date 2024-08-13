From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.blackjax: 1.2.2 -> 1.2.3
Date: Tue, 13 Aug 2024 06:08:56 +0000
Message-ID: <333635.rc1714716252@nixpkgs.nixlore.dev>
In-Reply-To: <333635.rc1712839130@nixpkgs.nixlore.dev>
References: <333635@nixpkgs.nixlore.dev> <333635.rc1712839130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333635#discussion_r1714716252
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
> @@ -88,11 +88,12 @@ buildPythonPackage rec {
> [...]
>      homepage = "https://jaxopt.github.io";
>      description = "Hardware accelerated, batchable and differentiable optimizers in JAX";
>      changelog = "https://github.com/google/jaxopt/releases/tag/jaxopt-v${version}";
> -    license = licenses.asl20;
> -    maintainers = with maintainers; [ bcdarwin ];
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ bcdarwin ];
> +    broken = stdenv.isDarwin;

I ended up skipping the few failing tests.
