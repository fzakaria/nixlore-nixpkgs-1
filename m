From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sun, 18 Aug 2024 12:06:59 +0000
Message-ID: <334715.rc1720961893@nixpkgs.nixlore.dev>
In-Reply-To: <334715.patch.3ff378e5d9fa@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.patch.3ff378e5d9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720961893
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    langgraph-checkpoint
> +    psycopg
> +  ];
> +
> +  pythonImportsCheck = [ "langgraph.checkpoint.postgres" ];
> +
> +  # Tests require database connection
> +  doCheck = false;

Can we use `postgresqlTestHook` here?
https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/postgresql-test-hook.section.md
