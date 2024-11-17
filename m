From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 17 Nov 2024 05:19:56 +0000
Message-ID: <352277.rc1845293230@nixpkgs.nixlore.dev>
In-Reply-To: <352277.rc1837741780@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.rc1837741780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1845293230
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -1,24 +1,123 @@
> [...]
> +    declare -A modules # Use associative array for unique module names
> +    while IFS= read -r lua_file; do
> +        if [[ "$lua_file" =~ lua/(.*)/init\.lua$ ]]; then
> +            modules["${BASH_REMATCH[1]}"]=1 # Capture "name" from `lua/name/init.lua`
> +        elif [[ "$lua_file" =~ lua/(.*)\.lua$ ]]; then
> +            # Capture full path as module name, e.g., `myplugin.utils` from `lua/myplugin/utils.lua`
> +            module_name="${BASH_REMATCH[1]//\//.}"
> +            modules["$module_name"]=1

Pushed an update with a more organized approach of identifying what should be main entry points.
