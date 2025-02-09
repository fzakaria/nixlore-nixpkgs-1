From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vimPlugins.rocks-nvim:_add_initLua_for_a_workin?= =?utf-8?q?g_out_of_the_box_exper=E2=80=A6?=
Date: Sun, 09 Feb 2025 17:55:49 +0000
Message-ID: <375083.rc1948159650@nixpkgs.nixlore.dev>
In-Reply-To: <375083.rc1927307157@nixpkgs.nixlore.dev>
References: <375083@nixpkgs.nixlore.dev> <375083.rc1927307157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375083#discussion_r1948159650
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

I had a luarocks in PATH for whatever reason. I've removed it to ease testing.
