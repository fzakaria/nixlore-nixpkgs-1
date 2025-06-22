From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hexstring: unbreak
Date: Sun, 22 Jun 2025 09:57:09 +0000
Message-ID: <418719.rc2160285234@nixpkgs.nixlore.dev>
In-Reply-To: <418719.patch.4578b4e63e32@nixpkgs.nixlore.dev>
References: <418719@nixpkgs.nixlore.dev> <418719.patch.4578b4e63e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418719#discussion_r2160285234
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2528,6 +2528,24 @@ with haskellLib;
> [...]
> +        ${pkgs.buildPackages.dos2unix}/bin/dos2unix src/Data/HexString.hs
> +      '';
> +    patches = old.patches or [ ] ++ [
> +      (pkgs.fetchpatch {
> +        name = "fix-base16-bytestring-compat";
> +        url = "https://github.com/solatis/haskell-hexstring/pull/4/commits/4f0a27c64ecb4a767eeea2efebebfd7edba18de0.patch";
> +        hash = "sha256-DHT566Ov1D++1VNjUor9xSeOsuSi2LPiIAGT55gqr8s=";
> +      })

The upstream repo wasn't updated in *10* years. I'll just assume that this PR will never get merged. But as soon as you clean up your repos and delete the fork accidentally, the URL will break. To keep this URL stable, you will need to keep your fork alive forever... which means you might as well just *actually fork it* (and take over the package on hackage) and not link to a PR. 

I really think we should put such patches in-tree, if there is no way to work with or change the upstream.
