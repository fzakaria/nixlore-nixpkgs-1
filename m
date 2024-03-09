From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sat, 09 Mar 2024 17:40:25 +0000
Message-ID: <286822.rc1518632029@nixpkgs.nixlore.dev>
In-Reply-To: <286822.rc1515280590@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.rc1515280590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1518632029
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -62,28 +62,33 @@ let
> [...]
> +
> +  LUA_CPATH_PATTERN = [
> +    "./?.so"
> +    "./lib/lua/${finalAttrs.luaversion}/?.so"
> +    "./lib/lua/${finalAttrs.luaversion}/loadall.so"
> +  ];
> +
> +  # to compare with the default value, run `luajit -e "print(package.path)"`

I removed it
