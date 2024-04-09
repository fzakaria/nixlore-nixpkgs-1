From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 09 Apr 2024 15:46:56 +0000
Message-ID: <301350.rc1557887949@nixpkgs.nixlore.dev>
In-Reply-To: <301350.rc1551019669@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev> <301350.rc1551019669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#discussion_r1557887949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute-attrs.nix b/pkgs/build-support/substitute/substitute-attrs.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +/*
> +  This is a wrapper around `substitute` in the stdenv, designed to be as easy to use as
> +  `substituteAll` but have fewer pitfalls.
> +
> +  Attribute arguments:
> +
> +  - `srcOrAttrs`: either the path to the file to substitute, or an attrset that fits into `substitute`

I think this can be just
```suggestion
  - `path`: A [string-like value](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.strings.isStringLike) of a [store path](https://nixos.org/manual/nix/stable/store/store-path.html#store-path).
```

Then both `./foo.patch` and derivations can be passed. It's a fairly standard notion to do this.

Oh and I'd also either implement it already, or at least leave the possibility open, to support full directories as well, instead of just single files.
