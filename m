From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Sun, 15 Jun 2025 17:10:06 +0000
Message-ID: <416089.rc2148548633@nixpkgs.nixlore.dev>
In-Reply-To: <416089.patch.4b155f51cf09@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev> <416089.patch.4b155f51cf09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#discussion_r2148548633
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -91,6 +91,20 @@
> [...]
> +    || (
> +      stdenv.targetPlatform.linker == "bfd"
> +      && (stdenv.targetCC.bintools.bintools.hasGold or false)
> +      && !stdenv.targetPlatform.isMusl
> +    ),
> +
> +  # Use the lld linker
> +  useLdLld ? false,

I find an interface with two `use` flags for different *values* odd. What about `withLinker = gold|bfd|lld` with the respective defaults?

We'd also not need an assert then.
