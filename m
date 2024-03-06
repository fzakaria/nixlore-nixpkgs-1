From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 23:18:04 +0000
Message-ID: <286822.rc1515275397@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1515275397
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -62,28 +62,33 @@ let
> [...]
> +    "./share/lua/luajit-${finalAttrs.version}/?/init.lua"
> +  ];
> +
> +  LUA_CPATH_PATTERN = [
> +    "./?.so"
> +    "./lib/lua/${finalAttrs.luaversion}/?.so"
> +    "./lib/lua/${finalAttrs.luaversion}/loadall.so"
> +  ];

this feels like the opposite of DRY

also, the way these variables are named makes it sound like they are part of the lua specification instead of being a nix implementation detail.
