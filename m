From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Mon, 18 Nov 2024 15:35:05 +0000
Message-ID: <352277.rc1846803315@nixpkgs.nixlore.dev>
In-Reply-To: <352277.rc1845487841@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.rc1845487841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1846803315
X-GitHub-Login: khaneliman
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

Do you mean implementing another loop to check for the specific name discovered in this matching path? We already test requiring the name later. Are you worried about a false negative test case? Because in auto discover mode we just succeed on first success since that might happen later.
