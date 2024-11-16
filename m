From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimUtils: plugins shouldn't be overrided by dependencies
Date: Sat, 16 Nov 2024 18:30:51 +0000
Message-ID: <355680.rc1845181278@nixpkgs.nixlore.dev>
In-Reply-To: <355680.rc1845083683@nixpkgs.nixlore.dev>
References: <355680@nixpkgs.nixlore.dev> <355680.rc1845083683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355680#discussion_r1845181278
X-GitHub-Login: PerchunPak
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

Because if we would prefer first element first, we overwrite our plugins with dependencies of other plugins. I tried to come up with an example, but evaluation of this function is too weird for me to understand.

I cannot come up for why you would want your custom plugins to be ignored, while we have [a good use case](https://github.com/NixOS/nixpkgs/pull/319233#issue-2347899631) for why you don't
