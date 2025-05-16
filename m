From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgvector: 0.3.6 -> 0.4.1
Date: Fri, 16 May 2025 16:32:22 +0000
Message-ID: <407658.rc2093357973@nixpkgs.nixlore.dev>
In-Reply-To: <407658.patch.0a6fd89773f2@nixpkgs.nixlore.dev>
References: <407658@nixpkgs.nixlore.dev> <407658.patch.0a6fd89773f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407658#discussion_r2093357973
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
> @@ -61,6 +65,12 @@ buildPythonPackage rec {
>      postgresqlTestUserOptions = "LOGIN SUPERUSER";
>    };
>  
> +  disabledTestPaths = [
> +    # DB error
> +    "tests/test_pg8000.py"
> +    "tests/test_sqlalchemy.py"
> +  ];

I think these are only failing because of the missing `USER` env var - https://github.com/pgvector/pgvector-python/blob/master/tests/test_pg8000.py#L7
