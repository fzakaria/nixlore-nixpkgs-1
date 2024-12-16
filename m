From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Mon, 16 Dec 2024 22:36:59 +0000
Message-ID: <352277.rc1887667616@nixpkgs.nixlore.dev>
In-Reply-To: <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1887667616
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -234,16 +234,48 @@ Finally, there are some plugins that are also packaged in nodePackages because t
> [...]
> +`neovimRequireCheck` is a simple test which checks if Neovim can requires lua modules without errors. This is often enough to catch missing dependencies.
>  
> -This can be manually added through plugin definition overrides in the [overrides.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/overrides.nix).
> +It accepts a single string for a module, or a list of module strings to test.
> +- `nvimRequireCheck = MODULE;`
> +- `nvimRequireCheck = [ MODULE1 MODULE2 ];`
> +
> +When `neovimRequireCheck` is not specified, we will search the plugin's directory for lua modules to attempt loading. This quick smoke test can catch obvious dependency errors that might be missed.

shouldn't it be `nvimRequireCheck` here ?
