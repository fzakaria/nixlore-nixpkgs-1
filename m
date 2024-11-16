From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Sat, 16 Nov 2024 17:11:51 +0000
Message-ID: <355680.rc1845101875@nixpkgs.nixlore.dev>
In-Reply-To: <355680.rc1845083683@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev> <355680.rc1845083683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#discussion_r1845101875
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -154,13 +154,18 @@ let
> [...]
> -  findDependenciesRecursively = plugins: lib.concatMap transitiveClosure plugins;
> +  findDependenciesRecursively =
> +    plugins:
> +    if plugins == [ ] then
> +      [ ]
> +    else
> +      let
> +        # reverse so lib.unique prefers the last duplicate plugin instead of the first one

but your fix might break other people setup where it's more important to get the latter. So isn't the proper fix to warn in case 2 files conflict ?
