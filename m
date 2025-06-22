From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hexstring: unbreak
Date: Sun, 22 Jun 2025 10:38:19 +0000
Message-ID: <418719.rc2160294788@nixpkgs.nixlore.dev>
In-Reply-To: <418719.rc2160285234@nixpkgs.nixlore.dev>
References: <418719@nixpkgs.nixlore.dev> <418719.rc2160285234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418719#discussion_r2160294788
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

We do have guidelines regarding when to vendor patches and when not to: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.

Edit: FWIW, I think the advice in https://github.com/NixOS/nixpkgs/pull/242528#issuecomment-1630083884 is partially good and partially bad. Opening an upstream Pull Request is the right thing to do - who knows, maybe the seemingly LLM-managed repository :confused: will eventually merge your PR. But linking to that PR to fetch the patch is not, imho. We'd *still* vendor the patch in this case.

(And I know others might disagree here, so don't consider my comment blocking)
