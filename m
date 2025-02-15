From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-land: Rewrite and migrate from elmPackages to pkgs/by-name
Date: Sat, 15 Feb 2025 20:40:14 +0000
Message-ID: <382369.rc1957187558@nixpkgs.nixlore.dev>
In-Reply-To: <382369.patch.9837de0da788@nixpkgs.nixlore.dev>
References: <382369@nixpkgs.nixlore.dev> <382369.patch.9837de0da788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382369#discussion_r1957187558
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -90,7 +90,7 @@ indent_style = unset
>  insert_final_newline = unset
>  trim_trailing_whitespace = unset
>  
> -[pkgs/development/compilers/elm/registry.dat]
> +[registry.dat]

btw this file is a binary which includes metadata for all the packages listed in https://package.elm-lang.org/ in theory it could be shared across all items packaged with elm2nix. So it depends if we would rather have one which sometimes needs to be updated (to maybe get some newly published packages) or if every package should include its own which means there would be some duplicated data spread around the repo.
