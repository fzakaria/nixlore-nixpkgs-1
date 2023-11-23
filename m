From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: save luarocks config as derivation
Date: Thu, 23 Nov 2023 16:25:52 +0000
Message-ID: <269402.rc1403580812@nixpkgs.nixlore.dev>
In-Reply-To: <269402.patch.9b25ada0a351@nixpkgs.nixlore.dev>
References: <269402@nixpkgs.nixlore.dev> <269402.patch.9b25ada0a351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269402#discussion_r1403580812
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -111,6 +112,12 @@ let
>    # explicitly inherit this for it to be available as a shell variable in the
>    # builder
>    rocksSubdir = "${self.pname}-${self.version}-rocks";
> +
> +  configFile = writeTextFile {
> +    name = pname + "-luarocks-config";

suggestion(probably doesn't matter):

```suggestion
    name = pname + "-luarocks-config.lua";
```
