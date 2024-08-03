From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diagnostic-languageserver: migrate from mkYarnPackage
Date: Sat, 03 Aug 2024 19:03:41 +0000
Message-ID: <331910.rc1702862180@nixpkgs.nixlore.dev>
In-Reply-To: <331910.patch.e8a6875398a7@nixpkgs.nixlore.dev>
References: <331910@nixpkgs.nixlore.dev> <331910.patch.e8a6875398a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331910#discussion_r1702862180
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diagnostic-languageserver/package.nix b/pkgs/by-name/di/diagnostic-languageserver/package.nix
> @@ -15,18 +20,17 @@
>      hash = "sha256-EFkvxMvtA5L6ZiDxrZxGnNAphNn/P3ra6ZrslplScZg=";
>    };
>  
> -  packageJSON = ./package.json;
> -  offlineCache = fetchYarnDeps {
> +  yarnOfflineCache = fetchYarnDeps {
>      yarnLock = "${src}/yarn.lock";

```suggestion
    yarnLock = "${finalAttrs.src}/yarn.lock";
```
