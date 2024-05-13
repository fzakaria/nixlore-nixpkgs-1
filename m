From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Mon, 13 May 2024 20:05:52 +0000
Message-ID: <309064.rc1599022831@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1595249685@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1595249685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1599022831
X-GitHub-Login: AndersonTorres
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

> This is not an answer to the question. @SuperSamus' answered this.

SuperSamus said what happens without the patch. 
I explained the origin and role of the patch.
Both are acceptable answers.

> I didn't mean to suggest to not patch `shaderc` at all, or to build it inside `duckstation`, I was only talking about how to define, and in what scope, the patched `shaderc`.

I am talking about this all along.
Is there anything confusing about what I am talking about?

> > The expression should be encapsulated, acting like a blackbox.
> 
> I disagree with that. It sounds like a philosophy you developed personally, and I never heard it before. 

You are shifting the burden here.

First, do you have a more technical reason besides your personal disagreement and ignorance? 
Personal disagreement and ignorance are not sufficient reasons to block a PR.

Second, there is nothing hindering me, or any contributor for that matter, of following philosophies developed personally while writing Nix expressions for Nixpkgs.

> Moreover, we had discussions at [RFC 166](https://github.com/NixOS/rfcs/pull/166) inventing and using Nix "docstring" format, to document near the inputs of an expression, exactly the kind of information about the role of inputs.

This is completely irrelevant to this thread.
The docstring standard is, or should be, completely capable to document any of the approaches discussed here.

> > For all effects and purposes, Nixpkgs is an API, sorta. It is not transparent to declare `shaderc` as an input when it is an implementation detail of that expression.
> 
> Sounds like this argument was derived from the derived from the blackbox philosophy, and I disagree with it as well.

Do you have a more technical reason besides your personal disagreement?

> If you explain this in comments, both near the initial inputs, and near the `finalAttrs.passthru.shaderc` line in `buildInputs`. It is not confusing IMO.

If it needs careful commenting, then it is confusing, or at least it is unexpected.

> The fact that shaderc is overridden, and it is not the same shaderc from pkgs, is in a way an information about the expression, that you help expose, by putting it in the passthru.

This is irrelevant here --  AND misleading: In the example you provided about Octave, you are not feeding the expression back via their passthru set, like `finalAttrs.passthru.XYZ`.

>  [This method is used in octave](https://github.com/NixOS/nixpkgs/blob/52493b0dfa0031b9b5f3edff7a96aea74d5a741b/pkgs/development/interpreters/octave/default.nix#L186-L202), and the `passthru` packages are later [used in `octavePackages`](https://github.com/NixOS/nixpkgs/blob/52493b0dfa0031b9b5f3edff7a96aea74d5a741b/pkgs/top-level/octave-packages.nix#L133-L136)

If you are to cite precedents, then I can cite occurrences similar to mine:

https://github.com/NixOS/nixpkgs/blob/52493b0dfa0031b9b5f3edff7a96aea74d5a741b/pkgs/top-level/all-packages.nix#L24296-L24312

> Correct, I am not against patching `shaderc`, I am only discussing where and how the patch should be applied.

Nice.
Do you have a more technical reason besides your personal preference?
