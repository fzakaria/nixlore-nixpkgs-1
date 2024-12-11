From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librenms: use db socket when set and add package option
Date: Wed, 11 Dec 2024 11:05:46 +0000
Message-ID: <359182.rc1879867218@nixpkgs.nixlore.dev>
In-Reply-To: <359182.patch.d512e0733898@nixpkgs.nixlore.dev>
References: <359182@nixpkgs.nixlore.dev> <359182.patch.d512e0733898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359182#discussion_r1879867218
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -60,6 +60,18 @@ in
> [...]
>  
> +    package = lib.mkPackageOption pkgs "librenms" { };
> +
> +    finalPackage = lib.mkOption {
> +      type = lib.types.package;
> +      readOnly = true;
> +      default = package;
> +      defaultText = lib.literalExpression "pkg";

LGTM now, just a little nitpick:
```suggestion
      defaultText = lib.literalExpression "package";
```
