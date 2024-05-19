From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.walrus: fix python 3.12 build
Date: Sun, 19 May 2024 08:59:07 +0000
Message-ID: <312546.rc1605984872@nixpkgs.nixlore.dev>
In-Reply-To: <312546.patch.317e40837c11@nixpkgs.nixlore.dev>
References: <312546@nixpkgs.nixlore.dev> <312546.patch.317e40837c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312546#discussion_r1605984872
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
> @@ -30,8 +38,9 @@ buildPythonPackage rec {
>    ];
>  
>    preCheck = ''
> -    ${pkgs.redis}/bin/redis-server &
> +    ${pkgs.redis}/bin/redis-server --port 7777 &
>      REDIS_PID=$!
> +    export WALRUS_REDIS_PORT=7777

```suggestion
    export WALRUS_REDIS_PORT=7777
    ${pkgs.redis}/bin/redis-server --port $WALRUS_REDIS_PORT &
    REDIS_PID=$!
```
