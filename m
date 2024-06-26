From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2raya: add cliPackage option
Date: Wed, 26 Jun 2024 14:16:14 +0000
Message-ID: <319526.rc1654962082@nixpkgs.nixlore.dev>
In-Reply-To: <319526.patch.8ab5342f76af@nixpkgs.nixlore.dev>
References: <319526@nixpkgs.nixlore.dev> <319526.patch.8ab5342f76af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319526#discussion_r1654962082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -6,11 +6,22 @@ with lib;
> [...]
> +        relatedPackages = [ "xray" "v2ray" ];
> +      };
>      };
>    };
>  
>    config = mkIf config.services.v2raya.enable {
> -    environment.systemPackages = [ pkgs.v2raya ];
> +    environment.systemPackages = [ (pkgs.v2raya.override { v2ray = config.services.v2raya.cliPackage; }) ];

This seems unnecessary complex and inflexible. 

```suggestion
    environment.systemPackages = [ cfg.package ];
```

This makes the configuration more straight forward and flexible, and people can also just overwrite the cli package or the entire package
