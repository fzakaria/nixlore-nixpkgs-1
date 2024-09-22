From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNeovimPlugin: pass a derivation to luaAttr
Date: Sun, 22 Sep 2024 16:55:10 +0000
Message-ID: <343564.rc1770593883@nixpkgs.nixlore.dev>
In-Reply-To: <343564.rc1769829136@nixpkgs.nixlore.dev>
References: <343564@nixpkgs.nixlore.dev> <343564.rc1769829136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343564#discussion_r1770593883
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

indeed. I've converted it into an if/else in a followup commit and tested with luaAttr = "haskell-tools.nvim". If that's good for you. I'll squash on merge .
