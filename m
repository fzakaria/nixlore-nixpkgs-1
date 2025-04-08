From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.oil-nvim: rebuild via lua51Packages
Date: Tue, 08 Apr 2025 10:45:29 +0000
Message-ID: <382652.rc2032919651@nixpkgs.nixlore.dev>
In-Reply-To: <382652.rc1999381799@nixpkgs.nixlore.dev>
References: <382652@nixpkgs.nixlore.dev> <382652.rc1999381799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382652#discussion_r2032919651
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2977,6 +2977,29 @@ buildLuarocksPackage {
> [...]
> +  }).outPath;
> +  src = fetchzip {
> +    url    = "https://github.com/stevearc/oil.nvim/archive/v2.15.0.zip";
> +    sha256 = "0rrv7wg0nwfj5fd6byxs4np1p18xxdzyv11ba6vqqh3s6z0qwawc";
> +  };
> +
> +  disabled = luaOlder "5.1";
> +  propagatedBuildInputs = [ nvim-web-devicons ];

I don't think it's getting updated, since there are no new releases on LuaRocks for `oil.nvim` from NURR as far as I can tell.
