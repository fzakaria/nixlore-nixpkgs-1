From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hexstring: unbreak
Date: Sun, 22 Jun 2025 11:01:34 +0000
Message-ID: <418719.rc2160300886@nixpkgs.nixlore.dev>
In-Reply-To: <418719.rc2160285234@nixpkgs.nixlore.dev>
References: <418719@nixpkgs.nixlore.dev> <418719.rc2160285234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418719#discussion_r2160300886
X-GitHub-Login: sternenseemann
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

This alternative is a little more resistant to force pushes.

```suggestion
      (pkgs.fetchpatch {
        name = "fix-base16-bytestring-compat";
        url = "https://github.com/solatis/haskell-hexstring/commit/4f0a27c64ecb4a767eeea2efebebfd7edba18de0.patch";
        hash = "sha256-DHT566Ov1D++1VNjUor9xSeOsuSi2LPiIAGT55gqr8s=";
      })
```

W.r.t. policy. We should not discuss it on this PR, but separately. For what it's worth, it has been the clear policy to prefer fetching patches over vendoring them in the context of `haskellPackages` for more than half a decade, so the current state of the PR is alright.
