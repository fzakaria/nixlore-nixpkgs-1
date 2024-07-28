From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 14:24:56 +0000
Message-ID: <330589.rc1694257884@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1694242787@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1694242787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1694257884
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
> @@ -62,17 +64,17 @@ in
> [...]
>      Default: a minimally functional recipe
>    */
> -, recipe ? (writeText "${pname}-recipe" ''
> -    (${ename} :fetcher git :url ""
> -              ${lib.optionalString (files != null) ":files ${files}"})
> +, recipe ? (writeText "${finalAttrs.pname}-recipe" ''
> +    (${finalAttrs.ename} :fetcher git :url ""
> +              ${lib.optionalString (finalAttrs.files or null != null) ":files ${finalAttrs.files}"})

> The error is not shown simply because the default value of `recipe` is not evaluated.

I beg to differ.

The build process actually [uses][1] `recipe`.

Building a recipe also works.

```console
> cat (nix build --include nixpkgs=$PWD --file . emacs.pkgs.git-undo.recipe --print-out-paths)
(git-undo :fetcher git :url ""
          )
```

Here is a minimal working example to show this pattern works:

```console
nix-repl> f = self: {x = self.y or 666; }                                         

nix-repl> (lib.fix f).x
666

nix-repl> 
```

[1]: https://github.com/NixOS/nixpkgs/blob/0f44621c076ad3dc27225de13894e5c36e8989a7/pkgs/applications/editors/emacs/build-support/melpa.nix#L95-L99
