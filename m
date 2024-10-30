From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lighthouse: add `package` option to service
Date: Wed, 30 Oct 2024 20:45:32 +0000
Message-ID: <285005.rc1823368442@nixpkgs.nixlore.dev>
In-Reply-To: <285005.patch.6b5d6b760e8f@nixpkgs.nixlore.dev>
References: <285005@nixpkgs.nixlore.dev> <285005.patch.6b5d6b760e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285005#discussion_r1823368442
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
> @@ -277,7 +284,7 @@ in {
>          # make sure the chain data directory is created on first run
>          mkdir -p ${cfg.validator.dataDir}/${cfg.network}
>  
> -        ${pkgs.lighthouse}/bin/lighthouse validator_client \
> +        ${cfg.package}/bin/lighthouse validator_client \

```suggestion
        ${lib.getExe cfg.package} validator_client \
```
