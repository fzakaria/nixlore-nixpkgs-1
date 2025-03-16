From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: shutdown on failure
Date: Sun, 16 Mar 2025 23:38:52 +0000
Message-ID: <389938.rc1997768580@nixpkgs.nixlore.dev>
In-Reply-To: <389938.patch.065fefd97565@nixpkgs.nixlore.dev>
References: <389938@nixpkgs.nixlore.dev> <389938.patch.065fefd97565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389938#discussion_r1997768580
X-GitHub-Login: sternenseemann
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

Using `propagatedBuildInputs` from the setup hook should also work in principle, shouldn't it? This would alleviate the burden of reimplementing existing logic here.
