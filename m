From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Mon, 13 May 2024 06:54:06 +0000
Message-ID: <309064.rc1597960619@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1595249685@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1595249685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1597960619
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2664,7 +2664,21 @@ with pkgs;
> [...]
>    };
>  
> -  duckstation = qt6Packages.callPackage ../applications/emulators/duckstation { };
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {
> +    shaderc = shaderc.overrideAttrs (old: {
> +      patches = (old.patches or [ ]) ++ [
> +        (fetchpatch {
> +          url = "file://${duckstation.src}/scripts/shaderc-changes.patch";

> > Hmm it is not clear from what you are saying, why does `shaderc` needs to get this patch.
> 
> Basically it is a vendoring, but made via patches instead of using git modules or scripts.

This is not an answer to the question. @SuperSamus' answered this.

> > If without the patch `duckstation` is not usable, then I don't think it is too bad if it is not trivial to override the `shaderc` that is eventually used.
> 
> It has an extra problem: if the shaderc is patched and built inside duckstation, then duckstation requires a nested building, and an expression should build only one thing, not two.

I didn't mean to suggest to not patch `shaderc` at all, or to build it inside `duckstation`, I was only talking about how to define, and in what scope, the patched `shaderc`.

> > Eitherway, when a user is attempting to override a package, usually they need to read the source code anyway, so I don't think the POLA argument applies here, because if anyway you have to read the source code you won't be "astonished".
> 
> The expression should be encapsulated, acting like a blackbox.

I disagree with that. It sounds like a philosophy you developed personally, and I never heard it before. Moreover, we had discussions at [RFC 166](https://github.com/NixOS/rfcs/pull/166) inventing and using Nix "docstring" format, to document near the inputs of an expression, exactly the kind of information about the role of inputs.

> For all effects and purposes, Nixpkgs is an API, sorta. It is not transparent to declare `shaderc` as an input when it is an implementation detail of that expression.

Sounds like this argument was derived from the derived from the blackbox philosophy, and I disagree with it as well.

> > You can still provide the user the ability to override the `shaderc` that is actually used in the package, by defining it in the `passthru`, and use it as so:
> 
> This is too confusing.

If you explain this in comments, both near the initial inputs, and near the `finalAttrs.passthru.shaderc` line in `buildInputs`. It is not confusing IMO.

> First, usually passthru is used to emit informations about the expression, not as an input.

The fact that `shaderc` is overridden, and it is not the same `shaderc` from `pkgs`, is in a way an information about the expression, that you help expose, by putting it in the `passthru`.

Secondly, this practice is very useful in cases such as this:

- `pkg1` requires a patched `pkg2`, named `pkg2'`.
- `pkg3` requires both `pkg1`, and `pkg2'`.

Defining `pkg1.passthru.pkg2 = pkg2';` helps accessing the overriden `pkg2` in the expression of `pkg3`. [This method is used in octave](https://github.com/NixOS/nixpkgs/blob/52493b0dfa0031b9b5f3edff7a96aea74d5a741b/pkgs/development/interpreters/octave/default.nix#L186-L202), and the `passthru` packages are later [used in `octavePackages`](https://github.com/NixOS/nixpkgs/blob/52493b0dfa0031b9b5f3edff7a96aea74d5a741b/pkgs/top-level/octave-packages.nix#L133-L136)

> Second, your suggestion looks like a convoluted form of doing the same: patching an input.

Correct, I am not against patching `shaderc`, I am only discussing where and how the patch should be applied.
