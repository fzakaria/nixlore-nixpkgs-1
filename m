From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Mon, 18 Nov 2024 20:27:11 +0000
Message-ID: <352277.rc1847225686@nixpkgs.nixlore.dev>
In-Reply-To: <352277.rc1845487841@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.rc1845487841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1847225686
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

> Are you worried about a false negative test case? Because in auto discover mode we just succeed on first success since that might happen later.

Yep, that's what I was worried about. Thanks for the clarification.
