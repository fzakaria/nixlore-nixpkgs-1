From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock: init fetcherOps per package
Date: Tue, 13 Aug 2024 00:06:30 +0000
Message-ID: <334136.rc1714490458@nixpkgs.nixlore.dev>
In-Reply-To: <334136.patch.3ed5055f0f5b@nixpkgs.nixlore.dev>
References: <334136@nixpkgs.nixlore.dev> <334136.patch.3ed5055f0f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334136#discussion_r1714490458
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -82,10 +87,11 @@ in
> [...]
>          packages =
>            mapAttrs
> -            (_: module:
> +            (modulePath: module:
>                let
>                  src = fetchModule {
>                    inherit module npmRoot;
> +                  fetcherOpts = lib.attrByPath [modulePath] {} fetcherOpts;

Nit:
I think this is nicer, and also more performant:
``` nix
fetcherOpts = fetcherOpts.${modulePath} or { }
```
