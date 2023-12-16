From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:40:05 +0000
Message-ID: <272380.rc1428613111@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785073864@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785073864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428613111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/fetch-deps.nix b/pkgs/build-support/gradle/fetch-deps.nix
> @@ -0,0 +1,32 @@
> +{ mitm-cache
> +, lib
> +}:
> +
> +{ data, pname ? throw "Please pass pname to fetchDeps", name ? "${pname}-deps", ... } @ attrs:
> +
> +let
> +  data' = if builtins.isPath data then builtins.fromJSON (builtins.readFile data) else data;

```suggestion
  data' = if builtins.isPath data then lib.importJSON data else data;
```
