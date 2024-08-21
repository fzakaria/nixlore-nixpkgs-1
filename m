From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.lze: init at 1.8.4
Date: Wed, 21 Aug 2024 06:38:48 +0000
Message-ID: <336067.rc1724478072@nixpkgs.nixlore.dev>
In-Reply-To: <336067.patch.f6fbb19b856c@nixpkgs.nixlore.dev>
References: <336067@nixpkgs.nixlore.dev> <336067.patch.f6fbb19b856c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336067#discussion_r1724478072
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -2489,6 +2489,29 @@ buildLuarocksPackage {
> [...]
>  
> +lze = callPackage({ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
> +buildLuarocksPackage {
> +  pname = "lze";
> +  version = "1.5.0-1";
> +  knownRockspec = (fetchurl {
> +    url    = "mirror://luarocks/lze-1.5.0-1.rockspec";
> +    sha256 = "1ag7kczm71s6wfjhsahcmxxj8xizxb2xlk6fcw5lvgqvibvcv5w1";

issue: Use `hash`.

Tip: You can `nix run .#luarocks-nix -- nix lze` to get the generated output manually.
