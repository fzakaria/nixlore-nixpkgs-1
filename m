From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.walrus: fix python 3.12 build
Date: Tue, 21 May 2024 09:56:57 +0000
Message-ID: <312546.rc1608012567@nixpkgs.nixlore.dev>
In-Reply-To: <312546.rc1607867969@nixpkgs.nixlore.dev>
References: <312546@nixpkgs.nixlore.dev> <312546.rc1607867969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312546#discussion_r1608012567
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
> @@ -30,7 +41,8 @@ buildPythonPackage rec {
>    ];
>  
>    preCheck = ''
> -    ${pkgs.redis}/bin/redis-server &
> +    export WALRUS_REDIS_PORT=7777

```diff
- export WALRUS_REDIS_PORT=7777
- ${pkgs.redis}/bin/redis-server --port $WALRUS_REDIS_PORT &
+ ${pkgs.redis}/bin/redis-server &
```
