From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add thunderbird policies
Date: Thu, 16 May 2024 06:41:55 +0000
Message-ID: <311669.rc1602702216@nixpkgs.nixlore.dev>
In-Reply-To: <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
References: <311669@nixpkgs.nixlore.dev> <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311669#discussion_r1602702216
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thunderbird.nix b/nixos/modules/programs/thunderbird.nix
> @@ -0,0 +1,97 @@
> [...]
> +    enable = lib.mkEnableOption "Thunderbird mail client";
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.thunderbird;
> +      description = "Thunderbird package to use.";
> +      defaultText = lib.literalExpression "pkgs.thunderbird";
> +    };

```suggestion
    package = lib.mkPackageOption pkgs "thunderbird" { };
```
