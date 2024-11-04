From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresqlPackages.pljava:init at version 1.6.7
Date: Mon, 04 Nov 2024 18:50:08 +0000
Message-ID: <353530.rc1828225558@nixpkgs.nixlore.dev>
In-Reply-To: <353530.patch.d16484c38660@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev> <353530.patch.d16484c38660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530#discussion_r1828225558
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pljava.nix b/pkgs/servers/sql/postgresql/ext/pljava.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "PL/Java extension for PostgreSQL";
> +    homepage = https://github.com/tada/pljava;
> +    license = licenses.bsd3;
> +    platforms = postgresql.meta.platforms;
> +    maintainers = [ maintainers.samrose ];
> +  };

You could add `changelog`, maybe like this?

```
changelog = "https://github.com/tada/pljava/releases/tag/V${lib.replaceStrings [ "." ] [ "_" ] version}";
```
