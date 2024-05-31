From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] melpaBuild: improve UX
Date: Fri, 31 May 2024 11:13:44 +0000
Message-ID: <316107.rc1622268600@nixpkgs.nixlore.dev>
In-Reply-To: <316107.patch.7f5aedecb5e7@nixpkgs.nixlore.dev>
References: <316107@nixpkgs.nixlore.dev> <316107.patch.7f5aedecb5e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316107#discussion_r1622268600
X-GitHub-Login: AndersonTorres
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

Well, I understand this is not accurate, but there are other fetchers too. 
The recipe description is a bit free-form:

https://github.com/melpa/melpa?tab=readme-ov-file#recipe-format

(I am cogitating something like a `writeMelpaRecipe` function that converts an input set to the format above.)
