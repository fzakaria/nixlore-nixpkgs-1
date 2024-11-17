From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 17 Nov 2024 15:15:30 +0000
Message-ID: <352277.rc1845487841@nixpkgs.nixlore.dev>
In-Reply-To: <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1845487841
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -1,24 +1,143 @@
> [...]
> +    # Check directory and organize lua files into buckets
> +    while IFS= read -r lua_file; do
> +        if [[ "$lua_file" =~ lua/([^/]+)/init\.lua$ ]]; then
> +            echo "$lua_file"
> +            lua_init+=("${BASH_REMATCH[1]}")
> +        elif [[ "$lua_file" =~ plugin/([^/]+)\.lua$ && ! "$lua_file" =~ ftplugin ]]; then
> +            echo "$lua_file"
> +            plugin+=("${BASH_REMATCH[1]}")

question: Does this match on `plugin` scripts?
I don't think you can `require` those, can you? Or is this part of the heuristics to determine the main module name? (which is a pretty good idea :+1:)
If so, we'd probably also want to check if there exists a lua module of that name.
