From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Wed, 13 Nov 2024 14:36:07 +0000
Message-ID: <355053.rc1840437445@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.e9079eafd76a@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.e9079eafd76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1840437445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5942,7 +5944,17 @@ with pkgs;
> [...]
>    yapf = with python3Packages; toPythonApplication yapf;
>  
> -  yarn-berry = callPackage ../development/tools/yarn-berry { };
> +  inherit
> +    ({
> +      yarn-berry3 = callPackage ../development/tools/yarn-berry { berryVersion = 3; };
> +
> +      yarn-berry4 = callPackage ../development/tools/yarn-berry { };

```suggestion
      yarn-berry_3 = callPackage ../development/tools/yarn-berry { berryVersion = 3; };

      yarn-berry_4 = callPackage ../development/tools/yarn-berry { };
```
