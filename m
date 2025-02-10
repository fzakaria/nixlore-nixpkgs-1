From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vimPlugins.rocks-nvim:_add_initLua_for_a_workin?= =?utf-8?q?g_out_of_the_box_exper=E2=80=A6?=
Date: Mon, 10 Feb 2025 11:18:03 +0000
Message-ID: <375083.rc1948866774@nixpkgs.nixlore.dev>
In-Reply-To: <375083.rc1922901502@nixpkgs.nixlore.dev>
References: <375083@nixpkgs.nixlore.dev> <375083.rc1922901502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375083#discussion_r1948866774
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2776,6 +2776,20 @@ in
> [...]
> +    # ["rocks_trees"] = {
> +    #   {
> +    #     ["name"] = "rocks.nvim",
> +    #     ["root"] = "/home/teto/.local/share/nvim/rocks"
> +    #   },
> +
> +    passthru.initLua = ''
> +      vim.g.luarocks_binary = "${neovim-unwrapped.lua.pkgs.luarocks_bootstrap}/bin/luarocks"

getExe is nice if you dont know the derivation passed as a parameter. Here we know it's always luarocks so any problem will be caught by a nixpkgs-review. The only foreseeable change I can imagine is switching luarocks to [rocks](https://github.com/nvim-neorocks/rocks). I prefer to update it then rather than paying a small runtime hit.
