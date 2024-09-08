From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] valgrind-light: set meta.description to clarify difference to valgrind
Date: Sun, 08 Sep 2024 10:39:26 +0000
Message-ID: <340428.rc1749178797@nixpkgs.nixlore.dev>
In-Reply-To: <340428.patch.79578378271d@nixpkgs.nixlore.dev>
References: <340428@nixpkgs.nixlore.dev> <340428.patch.79578378271d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340428#discussion_r1749178797
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19766,7 +19766,9 @@ with pkgs;
>    valgrind = callPackage ../development/tools/analysis/valgrind {
>      inherit (buildPackages.darwin) xnu bootstrap_cmds cctools;
>    };
> -  valgrind-light = res.valgrind.override { gdb = null; };
> +  valgrind-light = (res.valgrind.override { gdb = null; }).overrideAttrs (oldAttrs: {
> +    meta.description = "${oldAttrs.meta.description} (without GDB)";

Unfortunately this drops other `meta` fields: 

```
nix-repl> :p builtins.attrNames legacyPackages.x86_64-linux.valgrind.meta       
[ "available" "badPlatforms" "broken" "description" "homepage" "insecure" "license" "longDescription" "maintainers" "name" "outputsToInstall" "platforms" "position" "unfree" "unsupported" ]

nix-repl> :p builtins.attrNames legacyPackages.x86_64-linux.valgrind-light.meta
[ "available" "broken" "description" "insecure" "name" "outputsToInstall" "position" "unfree" "unsupported" ]
```

this should probably be somethling like

```nix
meta = oldAttrs.meta // { description = ...; };
```
