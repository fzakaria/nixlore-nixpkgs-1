From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNeovimPlugin: pass a derivation to luaAttr
Date: Sun, 22 Sep 2024 06:43:00 +0000
Message-ID: <343564.rc1769787817@nixpkgs.nixlore.dev>
In-Reply-To: <343564.patch.aee184b881d1@nixpkgs.nixlore.dev>
References: <343564@nixpkgs.nixlore.dev> <343564.patch.aee184b881d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343564#discussion_r1769787817
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
> @@ -13,11 +13,12 @@ in
>    {
>      # the lua attribute name that matches this vim plugin. Both should be equal
>      # in the majority of cases but we make it possible to have different attribute names
> -    luaAttr ? (normalizeName attrs.pname)
> +    luaAttr ? (lua.pkgs.${normalizeName attrs.pname})

issue: the comment above needs to be updated
