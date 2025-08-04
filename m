From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 04 Aug 2025 05:46:58 +0000
Message-ID: <380691.rc2250463556@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1995653422@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1995653422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2250463556
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -1,181 +1,238 @@
> [...]
> -import pluginupdate
> -from pluginupdate import PluginDesc, run_nix_expr
> +if t.TYPE_CHECKING:
> +    import collections.abc as c
>  
> -treesitter = importlib.import_module("nvim-treesitter.update")
> +# Always assunme CWD is the root of nixpkgs, later will figure out how to use the CLI flag
> +ROOT = Path.cwd() / "pkgs/applications/editors/vim/plugins"

I fixed it by adding support for `--nixpkgs-path` flag, now the user can specify nixpkgs dir using the CLI
