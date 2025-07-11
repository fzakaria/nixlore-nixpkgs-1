From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Fri, 11 Jul 2025 18:36:03 +0000
Message-ID: <424368.rc2201513567@nixpkgs.nixlore.dev>
In-Reply-To: <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev> <424368.patch.d3e4f784aa1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2201513567
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/env/default.nix b/pkgs/test/haskell/env/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  failures = lib.runTests {
> +    testCanSetEnv = {
> +      expr =
> +        (withEnv {
> +          PUPPY = "DOGGY";
> +        }).env.PUPPY;
> +      expected = "DOGGY";
> +    };

I think this should be doing something more clever to ensure that it's not just in passthru and actually lands in the derivation itself. Possibly `.drvAttrs` I think?
