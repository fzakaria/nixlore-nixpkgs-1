From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Thu, 15 Aug 2024 04:47:28 +0000
Message-ID: <330589.rc1717900614@nixpkgs.nixlore.dev>
In-Reply-To: <330589.patch.bdd773414192@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.patch.bdd773414192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1717900614
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
> @@ -62,24 +64,26 @@ in
>      recipe: Optional MELPA recipe.
>      Default: a minimally functional recipe
>    */
> -, recipe ? (writeText "${pname}-recipe" ''
> -    (${ename} :fetcher git :url ""
> -              ${lib.optionalString (files != null) ":files ${files}"})
> +, recipe ? (writeText "${finalAttrs.pname}-recipe" ''

Not something to address here and now:
Do we really need to use `writeText` for the recipe? Couldn't it be done inline in the builder instead, skipping the intermediate derivation?
