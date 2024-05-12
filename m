From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs, nwjs084: added versioning for the nwjs package
Date: Sun, 12 May 2024 09:44:31 +0000
Message-ID: <310809.rc1597600301@nixpkgs.nixlore.dev>
In-Reply-To: <310809.rc1597446391@nixpkgs.nixlore.dev>
References: <310809@nixpkgs.nixlore.dev> <310809.rc1597446391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310809#discussion_r1597600301
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19221,7 +19221,25 @@ with pkgs;
>  
>    norminette = callPackage ../development/tools/norminette { };
>  
> -  nwjs = callPackage ../development/tools/nwjs { };
> +  nwjs = callPackage ../development/tools/nwjs {
> +    version = "0.85.0";

A number of packages were broken by an upgrade to 0.85:
```
blheli-configurator (new package, https://github.com/NixOS/nixpkgs/pull/310820)
betaflight-configurator
inav-blackbox-explorer (new package, https://github.com/NixOS/nixpkgs/pull/310813)
```
Probably `betaflight-blackbox-explorer` is affected, too (I haven't packaged it yet)
