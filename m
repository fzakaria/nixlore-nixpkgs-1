From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add CUDA contributing section
Date: Thu, 10 Jul 2025 21:07:37 +0000
Message-ID: <414612.rc2198747887@nixpkgs.nixlore.dev>
In-Reply-To: <414612.rc2137625627@nixpkgs.nixlore.dev>
References: <414612@nixpkgs.nixlore.dev> <414612.rc2137625627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414612#discussion_r2198747887
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -241,6 +243,143 @@ stdenv.mkDerivation {
> [...]
> +      all =
> +        runCommand "magma-tests-all"
> +          {
> +            __structuredAttrs = true;
> +            strictDeps = true;
> +            nativeBuildInputs = [ finalAttrs.passthru.testers.all ];
> +            requiredSystemFeatures = lib.optionals cudaSupport [ "cuda" ];
> +          }

We agreed such a thing would be helpful but can be done at a later date.
