From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2raya: add cliPackage option
Date: Thu, 15 Aug 2024 13:07:00 +0000
Message-ID: <319526.rc1718382054@nixpkgs.nixlore.dev>
In-Reply-To: <319526.patch.8ab5342f76af@nixpkgs.nixlore.dev>
References: <319526@nixpkgs.nixlore.dev> <319526.patch.8ab5342f76af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319526#discussion_r1718382054
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -6,11 +6,22 @@ with lib;
> [...]
> +        default = pkgs.v2ray;
> +        defaultText = literalExpression "pkgs.v2ray";
> +        example = literalExpression "pkgs.xray";
> +        description = ''
> +          The package used for the cli binary.
> +        '';
> +        relatedPackages = [ "xray" "v2ray" ];
> +      };

```suggestion
      package = options.mkPackageOption pkgs "v2raya" { }
      cliPackage = options.mkOption {
        type = types.package;
        default = pkgs.v2ray;
        defaultText = literalExpression "pkgs.v2ray";
        example = literalExpression "pkgs.xray";
        description = ''
          The package used for the cli binary.
        '';
        relatedPackages = [ "xray" "v2ray" ];
      };
```
`package` almost always refers to the main package used. Since you also need `cliPackage`, use a separate option for it.
To avoid rebuilds, make sure the package's default `v2ray` attribute is set to the default for `cliPackage`.
