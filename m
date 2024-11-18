From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 18 Nov 2024 14:43:08 +0000
Message-ID: <355053.rc1846708403@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1837768609@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1837768609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1846708403
X-GitHub-Login: gador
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

done
