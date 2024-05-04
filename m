From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Sat, 04 May 2024 15:27:19 +0000
Message-ID: <307726.rc1590006216@nixpkgs.nixlore.dev>
In-Reply-To: <307726.rc1590001363@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.rc1590001363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1590006216
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -43,35 +49,44 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +    # gtk-launch
> +    --suffix PATH : "${lib.makeBinPath [ gtk3 ]}"
> +  '' + (if hasFeature "cairo" then ''
> +    --prefix LUA_PATH : "./?.lua;${luajitPackages.lgi}/share/lua/5.1/?.lua;${luajitPackages.lgi}/share/lua/5.1/?/init.lua;${luajit}/share/lua/5.1/\?.lua;${luajit}/share/lua/5.1/?/init.lua"
> +    --prefix LUA_CPATH : "./?.so;${luajitPackages.lgi}/lib/lua/5.1/?.so;${luajit}/lib/lua/5.1/?.so;${luajit}/lib/lua/5.1/loadall.so"
> +  '' else
> +    "");

fixed in https://github.com/NixOS/nixpkgs/pull/307726/commits/3567088dfebd8747ee10f028d1fddba07c69bf28, thanks!
