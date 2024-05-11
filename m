From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biboumi: add package option
Date: Sat, 11 May 2024 15:35:46 +0000
Message-ID: <289830.rc1597466565@nixpkgs.nixlore.dev>
In-Reply-To: <289830.patch.28e6e357dbe0@nixpkgs.nixlore.dev>
References: <289830@nixpkgs.nixlore.dev> <289830.patch.28e6e357dbe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289830#discussion_r1597466565
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/biboumi.nix b/nixos/modules/services/networking/biboumi.nix
> @@ -17,6 +17,13 @@ in
> [...]
>        enable = mkEnableOption (lib.mdDoc "the Biboumi XMPP gateway to IRC");
>  
> +      package = mkOption {
> +        description = lib.mdDoc "The Biboumi package to use";
> +        default = pkgs.biboumi;
> +        defaultText = literalExpression "pkgs.biboumi";
> +        type = types.package;
> +      };

```suggestion
      package = mkPackageOption pkgs "biboumi" { };
```
otherwise lgtm. thanks!
