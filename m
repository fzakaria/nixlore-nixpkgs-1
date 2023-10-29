From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erigon: add package option to override default version
Date: Sun, 29 Oct 2023 17:48:49 +0000
Message-ID: <264122.rc1375481596@nixpkgs.nixlore.dev>
In-Reply-To: <264122.patch.c250a4f38ebb@nixpkgs.nixlore.dev>
References: <264122@nixpkgs.nixlore.dev> <264122.patch.c250a4f38ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264122#discussion_r1375481596
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/erigon.nix b/nixos/modules/services/blockchain/ethereum/erigon.nix
> @@ -13,6 +13,13 @@ in {
> [...]
>        enable = mkEnableOption (lib.mdDoc "Ethereum implementation on the efficiency frontier");
>  
> +      package = mkOption {
> +        default = pkgs.erigon;
> +        defaultText = literalExpression "pkgs.erigon";
> +        type = types.package;
> +        description = lib.mdDoc "Package to use as Erigon node.";
> +      };

```suggestion
      package = mkPackageOptionMD pkgs "erigon" { };
```
