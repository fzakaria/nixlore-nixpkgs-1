From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: add cliPackage option
Date: Thu, 15 Aug 2024 15:12:18 +0000
Message-ID: <334876.rc1718547107@nixpkgs.nixlore.dev>
In-Reply-To: <334876.patch.16782bd5568b@nixpkgs.nixlore.dev>
References: <334876@nixpkgs.nixlore.dev> <334876.patch.16782bd5568b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334876#discussion_r1718547107
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -2,15 +2,31 @@
> [...]
> +        relatedPackages = [ "xray" "v2ray" ];
> +      };
>      };
>    };
>  
>    config = mkIf config.services.v2raya.enable {
> -    environment.systemPackages = [ pkgs.v2raya ];
> +    environment.systemPackages = [ (pkgs.v2raya.override { v2ray = cfg.cliPackage; }) ];

```suggestion
    environment.systemPackages = [ (cfg.package.override { v2ray = cfg.cliPackage; }) ];
```
Ditto for the other instance of `pkgs.v2raya.override`.
