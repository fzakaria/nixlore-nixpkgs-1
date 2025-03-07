From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tle: init at 1.4.0
Date: Fri, 07 Mar 2025 11:20:34 +0000
Message-ID: <387868.rc1984896435@nixpkgs.nixlore.dev>
In-Reply-To: <387868.patch.e7982b8195d0@nixpkgs.nixlore.dev>
References: <387868@nixpkgs.nixlore.dev> <387868.patch.e7982b8195d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387868#discussion_r1984896435
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_tle.nix b/pkgs/servers/sql/postgresql/ext/pg_tle.nix
> @@ -0,0 +1,35 @@
> [...]
> +    openssl
> +    libkrb5
> +  ];
> +
> +  meta = with lib; {
> +    broken = versionOlder postgresql.version "12";
> +    description = "Framework for building trusted language extensions for PostgreSQL";
> +    homepage = "https://github.com/aws/pg_tle";

```suggestion
    homepage = "https://github.com/aws/pg_tle";
    changelog = "https://github.com/aws/pg_tle/releases/tag/v${version}";
```

Having a changelog is good for automated updates, which will have a link to them.
