From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-pam: init at unstable-2015-07-03
Date: Sun, 07 Jan 2024 17:05:34 +0000
Message-ID: <277393.rc1444040491@nixpkgs.nixlore.dev>
In-Reply-To: <277393.rc1444040419@nixpkgs.nixlore.dev>
References: <277393@nixpkgs.nixlore.dev> <277393.rc1444040419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277393#discussion_r1444040491
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -59,6 +59,45 @@ rec {
>    # a fork of luarocks used to generate nix lua derivations from rockspecs
>    luarocks-nix = toLuaModule (callPackage ../development/tools/misc/luarocks/luarocks-nix.nix { });
>  
> + lua-pam = callPackage({fetchFromGitHub, linux-pam, openpam}: buildLuaPackage rec {
> +    pname = "lua-pam";
> +    version = "unstable-2015-07-03";
> +    # Needed for `disabled`, overridden in buildLuaPackage
> +    name = "${pname}-${version}";

Yes :/
