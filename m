From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Tue, 25 Mar 2025 19:50:20 +0000
Message-ID: <380691.rc2012835579@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1995653422@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1995653422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r2012835579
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

We can use `Path(__file__).parent.resolve()` to get the current file's directory.

If the newer `nix run` or `nix build` commands are used, then `__file__` would be an in-store path. I guess, since the script is intended to be run using its shebang, this is a non-issue. But I guess you could fallback to using `cwd()` if you detect that `__file__` is in the `/nix/store`?
