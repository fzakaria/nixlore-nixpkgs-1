From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.blackjax: 1.2.2 -> 1.2.3
Date: Sun, 11 Aug 2024 00:50:23 +0000
Message-ID: <333635.rc1712839130@nixpkgs.nixlore.dev>
In-Reply-To: <333635.patch.ebd5579dbf3b@nixpkgs.nixlore.dev>
References: <333635@nixpkgs.nixlore.dev> <333635.patch.ebd5579dbf3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333635#discussion_r1712839130
X-GitHub-Login: natsukium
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

Could you leave a reason?
