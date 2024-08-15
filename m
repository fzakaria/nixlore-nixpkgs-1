From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: add cliPackage option
Date: Thu, 15 Aug 2024 15:11:45 +0000
Message-ID: <334876.rc1718546418@nixpkgs.nixlore.dev>
In-Reply-To: <334876.patch.16782bd5568b@nixpkgs.nixlore.dev>
References: <334876@nixpkgs.nixlore.dev> <334876.patch.16782bd5568b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334876#discussion_r1718546418
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -2,15 +2,31 @@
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
      cliPackage = options.mkPackageOption pkgs "v2ray" {
        example = "pkgs.xray";
        extraDescription = "This is the package used for overriding the value of the `v2ray` attribute in the package set by `services.v2raya.package`.";
      };
```
This can be can simplified. It drops the `relatedPackages` attribute, but very few people ever look at those anyway. Feel free to change the `extraDescription` for something more appropriate. It is appended to the `"The v2ray package to use."` string.
