From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sun, 17 Nov 2024 15:10:45 +0000
Message-ID: <352277.rc1845487005@nixpkgs.nixlore.dev>
In-Reply-To: <352277.rc1845257597@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev> <352277.rc1845257597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#discussion_r1845487005
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
> @@ -1,24 +1,136 @@
> [...]
> +
> +        if [[ "$lua_file" =~ lua/(.*)/init\.lua$ ]]; then
> +            # Capture "name" from `lua/name/init.lua`
> +            modules["${BASH_REMATCH[1]}"]=1
> +        elif [[ "$lua_file" =~ lua/(.*)\.lua$ ]]; then
> +            # Capture full path as module name, e.g., `myplugin.utils` from `lua/myplugin/utils.lua`
> +            module_name="${BASH_REMATCH[1]//\//.}"
> +            modules["$module_name"]=1

If we only want to require the "main" module, this case is not needed. It would only be relevant if we wanted to require all modules (which as mentioned in another comment I don't think we should do).
