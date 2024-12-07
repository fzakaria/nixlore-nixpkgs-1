From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix cross eval issues
Date: Sat, 07 Dec 2024 16:40:20 +0000
Message-ID: <362546.rc1874530703@nixpkgs.nixlore.dev>
In-Reply-To: <362546.patch.e700e52405d7@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev> <362546.patch.e700e52405d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546#discussion_r1874530703
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -239,7 +239,7 @@ let
>    nativeBuildInputs =
>      [ autoreconfHook ]
>      ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform)
> -      [ buildPackages.stdenv.cc buildPackages.python ];
> +      [ buildPackages.stdenv.cc buildPackages.python2 ];

```suggestion
      [ buildPackages.stdenv.cc buildPackages.python27 ];
```
