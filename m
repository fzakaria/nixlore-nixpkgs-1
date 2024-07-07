From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fprintd: 1.94.2 -> 1.94.3, python312Packages.pypamtest 1.1.3 -> 1.1.5, fix build issues
Date: Sun, 07 Jul 2024 14:36:42 +0000
Message-ID: <325196.rc1667707113@nixpkgs.nixlore.dev>
In-Reply-To: <325196.patch.85bb7fba790d@nixpkgs.nixlore.dev>
References: <325196@nixpkgs.nixlore.dev> <325196.patch.85bb7fba790d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325196#discussion_r1667707113
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpam-wrapper/default.nix b/pkgs/development/libraries/libpam-wrapper/default.nix
> @@ -1,23 +1,34 @@
> [...]
> +    hash = "sha256-AtfkiCUvCxUfll6lOlbMyy5AhS5R2BGF1+ecC1VuwzM=";
>    };
>  
> +  patches = [
> +    (substituteAll {
> +      src = ./python.patch;
> +      siteDir = if enablePython then "${python.sitePackages}" else "";
> +      includeDir = if enablePython then "include/${lib.versions.major python.version}.${lib.versions.minor python.version}" else "";

```suggestion
      siteDir = lib.optionalString enablePython python.sitePackages;
      includeDir = lib.optionalString enablePython "include/${python.libPrefix}";
```
