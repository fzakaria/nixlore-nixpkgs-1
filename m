From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sat, 06 Jul 2024 15:33:55 +0000
Message-ID: <262124.rc1667383250@nixpkgs.nixlore.dev>
In-Reply-To: <262124.rc1667060563@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.rc1667060563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1667383250
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -131,25 +132,74 @@ let
> [...]
>        "test-ci-js"
> -    ];
> +    ]);
>  
>      checkFlags = [
>        # Do not create __pycache__ when running tests.
>        "PYTHONDONTWRITEBYTECODE=1"
> +    ] ++ lib.optionals (lib.versionAtLeast version "20") [

Done.
