From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] melpaBuild: improve UX
Date: Fri, 31 May 2024 13:07:57 +0000
Message-ID: <316107.rc1622395195@nixpkgs.nixlore.dev>
In-Reply-To: <316107.rc1622268600@nixpkgs.nixlore.dev>
References: <316107@nixpkgs.nixlore.dev> <316107.rc1622268600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316107#discussion_r1622395195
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

> To improve UX of this use case, my proposal is to add another argument `files ? null` for `melpaBuild` and use it for the default value of `recipe`.

Implemented.
