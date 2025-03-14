From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Fri, 14 Mar 2025 14:10:03 +0000
Message-ID: <380691.rc1995653422@nixpkgs.nixlore.dev>
In-Reply-To: <380691.r2685663052@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.r2685663052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1995653422
X-GitHub-Login: MattSturgeon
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

It should also be possible to get the running file's location, however that's only useful when run directly from the nixpkgs tree. If the updater is installed into the nix store, you'd still need a cli flag and/or current working dir.
