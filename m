From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Wed, 05 Nov 2025 12:24:13 +0000
Message-ID: <414558.rc2494248291@nixpkgs.nixlore.dev>
In-Reply-To: <414558.rc2491317942@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.rc2491317942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2494248291
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -335,6 +335,25 @@ rec {
> [...]
> +      let
> +        bintools = stdenv.cc.bintools.override {
> +          extraBuildCommands = ''
> +            wrap ld.wild ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +            wrap ${stdenv.cc.bintools.targetPrefix}ld.wild ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +          '';
> +        };

> To do the existing style attribute names with `by-name`, we would need to do `pkgs/by-name/wi/wild-unwrapped/package.nix` and then make this little bit `wild = ....` (or a tiny `pkgs/by-name/wi/wild/package.nix`. But that feels like an abuse of `by-name`.

It is not an abuse of by-name. Our goal is to migrate "everything" (as much as we can) to by-name. The by-name folder structure will be the primary "source of truth" for naming. This means that aliases, overrides, etc. will all be first-class citizens in by-name. So a "tiny package" is entirely OK to have.

That being said, you'll have to see whether the override interfaces still work out - often enough they don't, at least easily. We are working on improving by-name override propagation, but we're not there, yet.
