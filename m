From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Tue, 12 Nov 2024 11:31:14 +0000
Message-ID: <355053.rc1837944462@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1837768609@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1837768609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837944462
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

well, I just used the autoformat..I would leave the formatting as is and let the `nixfmt` do its thing..
