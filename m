From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.lze: init at 1.8.4
Date: Wed, 21 Aug 2024 07:10:07 +0000
Message-ID: <336067.rc1724522349@nixpkgs.nixlore.dev>
In-Reply-To: <336067.rc1724478072@nixpkgs.nixlore.dev>
References: <336067@nixpkgs.nixlore.dev> <336067.rc1724478072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336067#discussion_r1724522349
X-GitHub-Login: BirdeeHub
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

I did run that comand. This is what it gave me. It used sha256 (for reference, the nixpkgs being referenced here in my flake registry is unstable, but I also ran the command on the master branch and it gives the same thing)

```nix
nix run nixpkgs#luarocks-nix -- nix lze
path is '/nix/store/nq1k7y8b353mdsjg99jr9ycrv1r5iixx-v1.5.0.zip'
{ buildLuarocksPackage, fetchurl, fetchzip, luaOlder }:
buildLuarocksPackage {
  pname = "lze";
  version = "1.5.0-1";
  knownRockspec = (fetchurl {
    url    = "mirror://luarocks/lze-1.5.0-1.rockspec";
    sha256 = "1ag7kczm71s6wfjhsahcmxxj8xizxb2xlk6fcw5lvgqvibvcv5w1";
  }).outPath;
  src = fetchzip {
    url    = "https://github.com/BirdeeHub/lze/archive/v1.5.0.zip";
    sha256 = "05zgwb0jw5lnsqdbw3qs5025lz3w8w0bca72rzra5y2249hk8a4y";
  };

  disabled = luaOlder "5.1";

  meta = {
    homepage = "https://github.com/BirdeeHub/lze";
    description = "🦥 fork of lz.n, a dead simple lazy-loading Lua library for Neovim plugins, focused on extensibility";
    license.fullName = "GPL-2+";
  };
}
```
