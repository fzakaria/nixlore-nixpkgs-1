From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Tue, 12 Nov 2024 09:32:55 +0000
Message-ID: <355053.rc1837768609@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.5e2366d754d1@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.5e2366d754d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837768609
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -46,6 +46,22 @@ let
> [...]
>    );
> +
> +  frontend = stdenv.mkDerivation {
> +    inherit version yarnOfflineCache;
> +    name = "pgadmin4-frontend";
> +    src = "${src}/web";
> +
> +    nativeBuildInputs = [ yarnBerry3ConfigHook ];

Here too, I'd recommend (nit):

```suggestion
    nativeBuildInputs = [
      yarnBerry3ConfigHook
    ];
```
