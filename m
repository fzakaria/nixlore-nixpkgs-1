From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 02:21:16 +0000
Message-ID: <361573.rc1868626140@nixpkgs.nixlore.dev>
In-Reply-To: <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1868626140
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -227,10 +227,26 @@ in
> [...]
>          internal = true; # It is supposed to be selected automatically, but can be overridden by expert users.
>          default = selectModulePackage cfgZfs.package;
> +        apply = pkg: pkg.override { inherit (cfgZfs) allowNonLTS; };
>          type = lib.types.package;
>          description = "Configured ZFS kernel module package.";
>        };
>  
> +      allowNonLTS = lib.mkEnableOption ''

```suggestion
      allowNonLTSKernel = lib.mkEnableOption ''
```

ZFS itself has the concept of “LTS”, so IMO this should be disambiguated.
