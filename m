From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lighthouse: add `package` option to service
Date: Wed, 30 Oct 2024 20:45:17 +0000
Message-ID: <285005.rc1823368182@nixpkgs.nixlore.dev>
In-Reply-To: <285005.patch.6b5d6b760e8f@nixpkgs.nixlore.dev>
References: <285005@nixpkgs.nixlore.dev> <285005.patch.6b5d6b760e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285005#discussion_r1823368182
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
> @@ -229,7 +236,7 @@ in {
>          # make sure the chain data directory is created on first run
>          mkdir -p ${cfg.beacon.dataDir}/${cfg.network}
>  
> -        ${pkgs.lighthouse}/bin/lighthouse beacon_node \
> +        ${cfg.package}/bin/lighthouse beacon_node \

```suggestion
        ${lib.getExe cfg.package} beacon_node \
```
