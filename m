From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.langgraph*: 20241206 update
Date: Sat, 07 Dec 2024 19:31:09 +0000
Message-ID: <362648.rc1874552590@nixpkgs.nixlore.dev>
In-Reply-To: <362648.rc1874366837@nixpkgs.nixlore.dev>
References: <362648@nixpkgs.nixlore.dev> <362648.rc1874366837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362648#discussion_r1874552590
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix b/pkgs/development/python-modules/langgraph-checkpoint-postgres/default.nix
> @@ -46,23 +47,41 @@ buildPythonPackage rec {
> [...]
> +    postgresqlTestHook
> +    (postgresql.withPackages (p: [ p.pgvector ]))
>    ];
>  
> -  passthru = {
> -    updateScript = langgraph-sdk.updateScript;
> +  env = {
> +    postgresqlTestUserOptions = "LOGIN SUPERUSER";

Give me a sec, I'll do it.
