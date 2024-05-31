From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] melpaBuild: improve UX
Date: Fri, 31 May 2024 11:27:35 +0000
Message-ID: <316107.rc1622286689@nixpkgs.nixlore.dev>
In-Reply-To: <316107.rc1622268600@nixpkgs.nixlore.dev>
References: <316107@nixpkgs.nixlore.dev> <316107.rc1622268600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316107#discussion_r1622286689
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
> @@ -35,25 +35,31 @@ in
> [...]
> +    the build process.
> +  */
> +, commit ? (args.src.rev or "unknown")
> +  /*
> +    recipe: Optional MELPA recipe.  Default: a minimal but not accurate recipe
> +    You need to provide your own recipe if you want to set :file.
> +  */
> +, recipe ? (writeText "${pname}-recipe" ''(${ename} :fetcher git :url "")'')

I think the current implementation is good enough and reaches a good balance between complexity and functionality.

After reading related code of `melpaBuild`, [`package-recipe`][2] and [`package-build`][3], I find that only `:name`, `:version`, `:commit` and `:files` can affect the build process of `melpaBuild`.  `:fetcher` and `:url` (or `:repo`) are merely used to pass the [package-recipe--validate][1].  They cannot affect the build process of `melpaBuild`.  So I do not think extra complexity to provide a more accurate recipe is justified.

[1]: https://github.com/melpa/package-build/blob/d9ce37b82529827ce720ad3ccf4af887d19fcfb0/package-recipe.el#L162
[2]: https://github.com/melpa/package-build/blob/master/package-recipe.el
[3]: https://github.com/melpa/package-build/blob/master/package-build.el
