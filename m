From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2024-09-23 -> 0-unstable-2024-12-12
Date: Fri, 04 Apr 2025 10:03:16 +0000
Message-ID: <395804.rc2028507362@nixpkgs.nixlore.dev>
In-Reply-To: <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
References: <395804@nixpkgs.nixlore.dev> <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395804#discussion_r2028507362
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -10,27 +10,28 @@
> [...]
> -    rev = "40ebbc60ba48d8b08f763b07befba96382c5f027";
> -    hash = "sha256-lc96jOR8uXLcZFhN3wpSd9O5cUdKxllB8WWCh2oWuEw=";
> +    rev = "d8dc72c81b84ec12f791892a6377a7f6ec46ed3b";
> +    hash = "sha256-CzSyQVyeJVOP8NCsa7ST3atG87V1KPSBzTRi0brMFYw=";
>    };
>  
>    offlineCache = fetchYarnDeps {
>      yarnLock = src + "/yarn.lock";

Migrating from `mkYarnPackage` to `stdenv.mkDerivation`

```suggestion
    yarnLock = "${finalAttrs.src}/yarn.lock";
```
