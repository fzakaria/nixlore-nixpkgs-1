From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildNeovimPlugin: pass a derivation to luaAttr
Date: Sun, 22 Sep 2024 06:51:31 +0000
Message-ID: <343564.rc1769829136@nixpkgs.nixlore.dev>
In-Reply-To: <343564.patch.aee184b881d1@nixpkgs.nixlore.dev>
References: <343564@nixpkgs.nixlore.dev> <343564.patch.aee184b881d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343564#discussion_r1769829136
X-GitHub-Login: mrcjkb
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

issue: a deprecation causes a warning to be printed, but still works. 
This is a breaking change, because passing in a string is no longer possible. 

This should either use `lib.throwIf` (with the wording "no longer supported" instead of "deprecated" or it should use `lib.warnIf` and fall back to `lua.pkgs.${luaAttr}`.
