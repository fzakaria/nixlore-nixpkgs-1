From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Sat, 22 Feb 2025 12:02:06 +0000
Message-ID: <383377.rc1966502699@nixpkgs.nixlore.dev>
In-Reply-To: <383377.patch.a42d76501085@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev> <383377.patch.a42d76501085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377#discussion_r1966502699
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh b/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh
> @@ -12,6 +12,8 @@ postgresqlStart() {
>    # Server variables:
>    #  - only PGDATA: https://www.postgresql.org/docs/current/creating-cluster.html
>  
> +  export PGSSLMODE=${PGSSLMODE:-disable}
> +

I am curious: Did you hit a case where that was necessary to fix a build? Or is this another kind of performance improvement?
