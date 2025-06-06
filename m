From: "aescalera-defenseunicorns" <aescalera-defenseunicorns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uds: init at 0.27.6
Date: Fri, 06 Jun 2025 18:17:24 +0000
Message-ID: <414375.rc2132652508@nixpkgs.nixlore.dev>
In-Reply-To: <414375.rc2132423518@nixpkgs.nixlore.dev>
References: <414375@nixpkgs.nixlore.dev> <414375.rc2132423518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414375#discussion_r2132652508
X-GitHub-Login: aescalera-defenseunicorns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/uds/package.nix b/pkgs/by-name/ud/uds/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  env = {
> +    CGO_ENABLED = if stdenv.hostPlatform.isDarwin then "1" else "0";
> +  };
> +
> +  ldflags =
> +    let
> +      # Get versions from go.sum file

> To elaborate this further - "import from derivation" (IFD) refers to using functions like `readFile` to produce a Nix expression depending on the contents of a derivation (in this case, `src`). This requires pausing evaluation, evaluating the `src` derivation, and then resuming evaluation, which makes Nix unable to compute the whole derivation in advance and therefore makes it very slow and forbidden in Nixpkgs.

Thanks for your helping me understand why IFD is disallowed in nixpkgs -- that definitely makes sense.
If I'm understanding correctly, the IFD that I'm doing here is that I have a nix expression in the uds package derivation that is being called from the buildGoModule derivation in the build phase (the stuff below).
If I were to move it to any phase prior to the buildPhase (preConfigure, preBuild, postConfigure), it wouldn't be an issue, correct?

This probably explains some of the weird issues I was troubleshooting while writing this :P

I'd love to have a deeper understanding of why disallowing IFD in nixpkgs matters. 
It makes sense to me that the source code of the go module has to be read during build time in order to build the code, but the nix expression I wrote only reads from the source code. Interacting with external systems would of course introduce indeterminism in the builds, but in this case I think I'm trying to set them later because there isn't a convenient way to do this in buildGoModule without writing a custom buildPhase.

> This whole logic is _really_ contrived. Are all of these parameters required? If so then it might be worthwhile to precompute these versions and store them in a locally-available file, which can be updated with an automatic update script.

This certainly isn't ideal. I was surprised that there didn't appear to be a standard method for passing ldflags with script-generated values -- even trying to override or add to environment variables didn't work. This has been SOP for most of the go CI I've worked on.

UDS can be used to build itself ([that's how it's done in CI](https://github.com/defenseunicorns/uds-cli/blob/3d1880cabd2e7b1b76eac9750318efe951bb1d5c/.github/workflows/nightly-release.yaml#L34C1-L39C28)), so we could set this up similar to the [go package](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/go/), if you think that's a better approach.
