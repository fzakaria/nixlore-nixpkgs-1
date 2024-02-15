From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: accept structured luarocks config
Date: Thu, 15 Feb 2024 21:34:41 +0000
Message-ID: <288669.rc1491697794@nixpkgs.nixlore.dev>
In-Reply-To: <288669.patch.26ad902dfc37@nixpkgs.nixlore.dev>
References: <288669@nixpkgs.nixlore.dev> <288669.patch.26ad902dfc37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288669#discussion_r1491697794
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -116,23 +117,36 @@ let
> [...]
> +    luarocksConfig' = lib.recursiveUpdate luarocksConfig
> +      (lib.optionalAttrs (attrs ? extraVariables) (lib.warn "extraVariables in buildLuarocksPackage is deprecated, use luarocksConfig instead"
> +      {
> +        inherit (attrs) extraVariables;
> +      }))
> +    ;
> +  in lib.recursiveUpdate generatedConfig luarocksConfig';
> +

question: I'm a bit confused here, so I just want to make sure...

in `lua-modules/overrides.nix`, it looks like what used to be `extraVariables` is now passed in via `luarocksConfig.variables`.

But this looks to me like `extraVariables` are merged into `luarocksConfig`, not `luarocksConfig.variables`?
