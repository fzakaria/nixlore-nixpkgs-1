From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 10 Mar 2024 18:17:54 +0000
Message-ID: <294504.rc1518923976@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1518580484@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1518580484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1518923976
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -73,11 +73,18 @@ let
>  
>      nativeBuildInputs = [
>        cython_3
> +      # needed to find pg_config with strictDeps
> +      # TODO: switch to pkg-config upstream
> +      # https://github.com/psycopg/psycopg2/issues/1001

> wrong psycopg, this is psycopg(3).

So there is no issue in the psycopg v3 issue tracker for pkg-config, so I guess I'd just remove the link here, but keep the TODO? @SuperSandro2000 you wrote that commit, I cherry-picked. WDYT?

```suggestion
```
