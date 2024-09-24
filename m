From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages: refactor extension checks with helper
Date: Tue, 24 Sep 2024 21:10:42 +0000
Message-ID: <343486.rc1774098577@nixpkgs.nixlore.dev>
In-Reply-To: <343486.rc1772014254@nixpkgs.nixlore.dev>
References: <343486@nixpkgs.nixlore.dev> <343486.rc1772014254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343486#discussion_r1774098577
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgjwt.nix b/pkgs/servers/sql/postgresql/ext/pgjwt.nix
> @@ -19,7 +19,17 @@ stdenv.mkDerivation {
>  
>    passthru.updateScript = unstableGitUpdater { };
>  
> -  passthru.tests = { inherit (nixosTests) pgjwt; };
> +  passthru.tests = {
> +    inherit (nixosTests) pgjwt;

Oof, this doesn't even evaluate:

```
       error: undefined variable 'pgjwt'
       at /home/ma27/Projects/nixpkgs/nixos/tests/pgjwt.nix:28:131:
           27|     master.succeed(
           28|         "${pkgs.gnused}/bin/sed -e '12 i CREATE EXTENSION pgcrypto;\\nCREATE EXTENSION pgtap;\\nSET search_path TO tap,public;' ${pgjwt.src}/test.sql > /tmp/test.sql"
             |                                                                                                                                   ^
           29|     )
```
