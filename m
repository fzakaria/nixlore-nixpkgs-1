From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: add `package` option
Date: Sun, 01 Jun 2025 07:39:10 +0000
Message-ID: <411451.rc2118838342@nixpkgs.nixlore.dev>
In-Reply-To: <411451.patch.101965187eb1@nixpkgs.nixlore.dev>
References: <411451@nixpkgs.nixlore.dev> <411451.patch.101965187eb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411451#discussion_r2118838342
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -4,22 +4,30 @@
> [...]
> +    enable = lib.mkEnableOption "dnscrypt-proxy2";
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.dnscrypt-proxy;
> +      defaultText = lib.literalExpression "pkgs.dnscrypt-proxy";
> +      description = "The package to use";
> +    };

```suggestion
    package = lib.mkPackageOption pkgs "dnscrypt-proxy" { };
```
