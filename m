From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNeovimPlugin: pass a derivation to luaAttr
Date: Sun, 22 Sep 2024 18:01:11 +0000
Message-ID: <343564.rc1770604504@nixpkgs.nixlore.dev>
In-Reply-To: <343564.rc1769829136@nixpkgs.nixlore.dev>
References: <343564@nixpkgs.nixlore.dev> <343564.rc1769829136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343564#discussion_r1770604504
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
> @@ -13,11 +13,12 @@ in
> [...]
> -    luaAttr ? (normalizeName attrs.pname)
> +    luaAttr ? (lua.pkgs.${normalizeName attrs.pname})
>      , ...
>    }@attrs:
>      let
> -      originalLuaDrv = lua.pkgs.${luaAttr};
> +      # warning added Sep 2024
> +      originalLuaDrv = lib.warnIf (lib.typeOf luaAttr == "string") "luaAttr as string is deprecated. Pass a lua derivation directly ( e.g., `buildNeovimPlugin { luaAttr = lua.pkgs.plenary-nvim; }`)" luaAttr;

I had to restore the default for luaAttr else the plugins in `vim/generated.nix` would fail to eval. So if you dont set pname and luaAttr the eval will fail. I preferred to do that since the handling of vim/generated.nix will change one way or another.
(my first take is https://github.com/NixOS/nixpkgs/pull/342884 but I dont like adding yet another updater so hopefully we can do better)
