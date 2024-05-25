From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.toml-edit: unbreak on darwin
Date: Sat, 25 May 2024 13:30:34 +0000
Message-ID: <314576.rc1614668361@nixpkgs.nixlore.dev>
In-Reply-To: <314576.patch.a9bf74b3adbb@nixpkgs.nixlore.dev>
References: <314576@nixpkgs.nixlore.dev> <314576.patch.a9bf74b3adbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314576#discussion_r1614668361
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -734,6 +734,9 @@ in
>        hash = "sha256-2P+mokkjdj2PccQG/kAGnIoUPVnK2FqNfYpHPhsp8kw=";
>      };
>  
> +    NIX_LDFLAGS = lib.optionalString stdenv.isDarwin
> +      (if lib.hasPrefix "luajit" lua.name then "-lluajit-${lua.luaversion}" else "-llua");

`lua.lib.isLuaJIT ` allows to have a single check, ie., would be better
