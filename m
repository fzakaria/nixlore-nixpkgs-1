From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 20:23:01 +0000
Message-ID: <392471.rc2010874053@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2009390743@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2009390743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010874053
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2794,18 +2758,6 @@ in
> [...]
> -  # NOTE: this overrides a luaPackages-based plugin
> -  rest-nvim = super.rest-nvim.overrideAttrs {
> -    dependencies = with self; [
> -      plenary-nvim
> -      (nvim-treesitter.withPlugins (p: [
> -        p.http
> -        p.json
> -      ]))

So, not sure if rockspec is accurate... they don't list `plenary-nvim` as a dep and it's not in overrides in lua-modules. But, we had to add that to get the neovim-require-check-hook to pass when it was built with `buildVimPlugin` https://github.com/nixos/nixpkgs/blob/master/pkgs/development/lua-modules/generated-packages.nix#L3188-L3188

It wasn't the correct way to declare a tree-sitter grammar dependency anyways, and not sure why `json` would be required for this plugin. It's not documented as a requirement upstream.
