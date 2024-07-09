From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-redis-lock: fix tests for django support
Date: Tue, 09 Jul 2024 12:13:47 +0000
Message-ID: <325600.rc1670420195@nixpkgs.nixlore.dev>
In-Reply-To: <325600.patch.1df869716369@nixpkgs.nixlore.dev>
References: <325600@nixpkgs.nixlore.dev> <325600.patch.1df869716369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325600#discussion_r1670420195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
> @@ -30,12 +30,18 @@ buildPythonPackage rec {
>      hash = "sha256-Sr0Lz0kTasrWZye/VIbdJJQHjKVeSe+mk/eUB3MZCRo=";
>    };
>  
> +  # Fix django tests
> +  prePatch = lib.optionalString withDjango ''

```suggestion
  postPatch = lib.optionalString withDjango ''
```
otherwise patches might not apply
