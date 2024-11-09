From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sat, 09 Nov 2024 12:12:59 +0000
Message-ID: <352277.rc1835349785@nixpkgs.nixlore.dev>
In-Reply-To: <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.patch.6ebffd546a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1835349785
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -1,24 +1,117 @@
> [...]
> +    echo "Running module discovery in source directory..."
> +
> +    declare -A modules # Use associative array for unique module names
> +    while IFS= read -r lua_file; do
> +        if [[ "$lua_file" =~ lua/(.*)/init\.lua$ ]]; then
> +            modules["${BASH_REMATCH[1]}"]=1 # Capture "name" from `lua/name/init.lua`
> +        elif [[ "$lua_file" =~ /([^/]+)\.lua$ ]]; then
> +            modules["${BASH_REMATCH[1]}"]=1 # Capture "name" from `name.lua`

This captures `lua/myplugin/utils.lua` as `utils` instead of `myplugin.utils`. Could you add a check if the file is in `lua/`, then capture the full path as module name? Also, would be great to disable `stop_on_first_success` for such cases
