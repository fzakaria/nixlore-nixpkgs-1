From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgvector: 0.3.6 -> 0.4.1
Date: Sat, 17 May 2025 19:12:53 +0000
Message-ID: <407658.rc2094191294@nixpkgs.nixlore.dev>
In-Reply-To: <407658.rc2093357973@nixpkgs.nixlore.dev>
References: <407658@nixpkgs.nixlore.dev> <407658.rc2093357973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407658#discussion_r2094191294
X-GitHub-Login: fabaff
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

Yes, they are. I made a couple of attempts to set `USER` which different values but I was not able to find the right one or I didn't spend enough time searching for it in docs.
