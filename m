From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.beancount: 2.3.6 -> 3.1.0
Date: Tue, 18 Feb 2025 21:53:05 +0000
Message-ID: <371541.rc1960644953@nixpkgs.nixlore.dev>
In-Reply-To: <371541.rc1960100833@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev> <371541.rc1960100833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541#discussion_r1960644953
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beanquery/default.nix b/pkgs/development/python-modules/beanquery/default.nix
> @@ -9,16 +9,27 @@
>    setuptools,
>    tatsu,
>  }:
> +let
> +  tatsu-lts = tatsu.overrideAttrs (oldAttrs: {

Added a new package as `tatsu-lts` but now `beanquery` fails to build with

```
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for beanquery-0.2.0.dev0-py3-none-any.whl
       >   - tatsu-lts not installed
       For full logs, run 'nix log /nix/store/f3b2b59lk9hw9d75j0nyaqp1lqmgdi8c-python3.12-beanquery-0.2.0-unstable-2025-01-10.drv'.
```

Not sure why and will have to investigate.
