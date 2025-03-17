From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.oil-nvim: rebuild via lua51Packages
Date: Mon, 17 Mar 2025 18:24:19 +0000
Message-ID: <382652.rc1999381799@nixpkgs.nixlore.dev>
In-Reply-To: <382652.patch.9cd7492b3e09@nixpkgs.nixlore.dev>
References: <382652@nixpkgs.nixlore.dev> <382652.patch.9cd7492b3e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382652#discussion_r1999381799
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

It does _not_ depend on `nvim-web-devicons`, it's an optional dependency (in fact it also supports `mini.icons` as an alternative).

Basically the same issue as https://github.com/nvim-neorocks/nurr/pull/45.
