From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 09:26:31 +0000
Message-ID: <299429.rc1555510815@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1553793772@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1553793772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555510815
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqliteschema/default.nix b/pkgs/development/python-modules/sqliteschema/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  propagatedBuildInputs = [
> +    mbstrdecoder
> +    tabledata
> +    typepy
> +  ];
> +
> +  pythonImportsCheck = [ "sqliteschema" ];
> +  doCheck = false;

Added a comment [here](https://github.com/NixOS/nixpkgs/blob/d0533394380c21ab7a09918729e7297268944ab7/pkgs/development/python-modules/sqliteschema/default.nix#L31-L32) to explain why the tests are not run. The reason is, enabling tests would trigger infinite recursion due to circular dependency between `sqliteschema` and `simplesqlite`.
