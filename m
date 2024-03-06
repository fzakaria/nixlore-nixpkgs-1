From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 23:26:13 +0000
Message-ID: <286822.rc1515281691@nixpkgs.nixlore.dev>
In-Reply-To: <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev> <286822.patch.640cdcb814ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#discussion_r1515281691
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -62,28 +62,33 @@ let
> [...]
> +  LUA_CPATH_PATTERN = [
> +    "./?.so"
> +    "./lib/lua/${finalAttrs.luaversion}/?.so"
> +    "./lib/lua/${finalAttrs.luaversion}/loadall.so"
> +  ];
> +
> +  # to compare with the default value, run `luajit -e "print(package.path)"`
> +  # we patch the defaults otherwise `;;` will revert to an FHS setting

we are no longer patching this here.
