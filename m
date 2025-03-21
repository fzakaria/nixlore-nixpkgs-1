From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: shutdown on failure
Date: Fri, 21 Mar 2025 18:14:29 +0000
Message-ID: <389938.rc2008096595@nixpkgs.nixlore.dev>
In-Reply-To: <389938.rc1997768580@nixpkgs.nixlore.dev>
References: <389938@nixpkgs.nixlore.dev> <389938.rc1997768580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389938#discussion_r2008096595
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh b/pkgs/by-name/po/postgresqlTestHook/postgresql-test-hook.sh
> @@ -1,8 +1,9 @@
> -preCheckHooks+=('postgresqlStart')
> -postCheckHooks+=('postgresqlStop')
> +preCheckHooks+=(postgresqlStart)
> +postCheckHooks+=(postgresqlStop)
>  
>  
>  postgresqlStart() {
> +  PATH="@postgresqlDev@/bin:@postgresql@/bin:$PATH"

> Using `propagatedBuildInputs` from the setup hook should also work in principle, shouldn't it

It does indeed, thanks!
