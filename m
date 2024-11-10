From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certmonger: init at 0.79.19
Date: Sun, 10 Nov 2024 19:45:29 +0000
Message-ID: <290729.rc1835768247@nixpkgs.nixlore.dev>
In-Reply-To: <290729.patch.652b3fd3b440@nixpkgs.nixlore.dev>
References: <290729@nixpkgs.nixlore.dev> <290729.patch.652b3fd3b440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290729#discussion_r1835768247
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmonger.nix b/nixos/modules/services/security/certmonger.nix
> @@ -0,0 +1,75 @@
> [...]
> +    enable = lib.mkEnableOption (lib.mdDoc "certmonger service");
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.certmonger;
> +      defaultText = lib.literalExpression "pkgs.certmonger";
> +      description = lib.mdDoc "certmonger package";
> +    };

```suggestion
    package = lib.mkPackageOption pkgs "certmonger" { };
```
