From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add documentation for `pkgs.{substitute,substituteAll,substituteAllFiles}`
Date: Wed, 31 Jul 2024 15:28:09 +0000
Message-ID: <326383.rc1698713641@nixpkgs.nixlore.dev>
In-Reply-To: <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
References: <326383@nixpkgs.nixlore.dev> <326383.patch.65bb6ca25df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326383#discussion_r1698713641
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
> @@ -0,0 +1,97 @@
> +# Build Support {#sec-build-support}
> +
> +## `pkgs.substitute` {#pkgs-substitute}
> +
> +`pkgs.substitute` is a wrapper around [the `substitute` function](#fun-substitute) provided by the
> +stdenv. It replaces strings in `src` as specified by the `substitutions` argument.

"The stdenv" is not a meaningful expression. Either say "the standard environment" if you mean the set of environment variables and Bash functions provided to derivations, or say `stdenv` if your mean that code object. In this case it we should make clear it's about the first. I actually misinterpreted it on the first pass!

```suggestion
`pkgs.substitute` is a wrapper around [the `substitute` Bash function](#fun-substitute) in the standard environment.
It replaces strings in `src` as specified by the `substitutions` argument.
```

Please wrap lines at each sentence, this makes suggestions easier to make for reviews and easier to read for you. This is a general rule in all Nix-related documentation.
