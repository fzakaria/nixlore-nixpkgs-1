From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uds: init at 0.27.6
Date: Fri, 06 Jun 2025 18:55:56 +0000
Message-ID: <414375.rc2132728181@nixpkgs.nixlore.dev>
In-Reply-To: <414375.rc2132423518@nixpkgs.nixlore.dev>
References: <414375@nixpkgs.nixlore.dev> <414375.rc2132423518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414375#discussion_r2132728181
X-GitHub-Login: pluiedev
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

> If I were to move it to any phase prior to the buildPhase (preConfigure, preBuild, postConfigure), it wouldn't be an issue, correct?

It would still constitute as an IFD, because the derivation still won't have a fully known value when first evaluated. Instead you need to avoid doing `readFile` from `src` entirely.

> It makes sense to me that the source code of the go module has to be read during build time in order to build the code, but the nix expression I wrote only reads from the source code.

There's two layers going on here - *evaluation time* and *build time*. The way Nix works is that the Nix file is first evaluated, and it creates a "derivation" - a plan for the *builder* who actually runs some Bash scripts and build the final package. The reason why IFD is problematic is because you need to first evaluate the main package, stop evaluating it, evaluate the inner package (`src`), get the result from it by reading the outputted `go.sum`, and then evaluation of the main package can continue, which eventually produces the build plan for the builder, which actually builds the main package. Because Nixpkgs has hundreds of thousands of packages we can't afford to have this pause at all, and therefore we ban it outright.

> I was surprised that there didn't appear to be a standard method for passing ldflags with script-generated values 

`ldflags` is exactly for that. Note that it's perfectly valid to generate ldflags using purely evaluation-time known expressions, like say `map`ping over a list into a list of flags or even getting the metadata from another package, it's just not possible to derive the result that can only be known from *building* a package and reading the contents of its outputs.

This is a very, very common problem throughout Nixpkgs, and the only workaround is to precompute the values into a source that does *not* require reading outputs from another package, such as locally storing a lockfile or a generated Nix expression. You don't see this elsewhere because other toolchains don't suffer nearly as much from the problem of sheer scale as Nixpkgs. (And of course, most of them aren't driven using a lazy-evaluation based meta-DSL that generates reproducible build instructions.)
