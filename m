From: "joshainglis" <joshainglis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pgddl: init at 0.29
Date: Fri, 31 Jan 2025 04:25:16 +0000
Message-ID: <377938.rc1936659874@nixpkgs.nixlore.dev>
In-Reply-To: <377938.rc1935827114@nixpkgs.nixlore.dev>
References: <377938@nixpkgs.nixlore.dev> <377938.rc1935827114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377938#discussion_r1936659874
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgddl/0001-replace-shebangs.diff b/pkgs/servers/sql/postgresql/ext/pgddl/0001-replace-shebangs.diff
> @@ -0,0 +1,27 @@
> [...]
> +
> + my $v1=`pg_config --version`;
> + if($v1=~/(\d+)\.(\d+)/) {
> +--- a/bin/pgsqlpp
> ++++ b/bin/pgsqlpp
> +@@ -1,4 +1,4 @@
> +-#!/usr/bin/perl
> ++#!@perl@

Updated to use `patchShebangs`. Much nicer. Thanks for pointing that one out!
