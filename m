From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/hebbot: make hebbot package configurable
Date: Wed, 11 Dec 2024 20:18:17 +0000
Message-ID: <355969.rc1880873939@nixpkgs.nixlore.dev>
In-Reply-To: <355969.patch.5c77f148248d@nixpkgs.nixlore.dev>
References: <355969@nixpkgs.nixlore.dev> <355969.patch.5c77f148248d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355969#discussion_r1880873939
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/hebbot.nix b/nixos/modules/services/matrix/hebbot.nix
> @@ -20,6 +20,14 @@ in
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.hebbot;
> +        defaultText = lib.literalExpression "pkgs.hebbot";
> +        description = ''
> +          hebbot package to use.
> +        '';
> +      };

Can be simplified with ´lib.mkPackageOption´.

```suggestion
      package = lib.mkPackageOption pkgs "hebbot";
```
