From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix pg_config / postgresql headers moved to dev output
Date: Sat, 24 Aug 2024 11:45:22 +0000
Message-ID: <336994.rc1729946603@nixpkgs.nixlore.dev>
In-Reply-To: <336994.patch.050689db307b@nixpkgs.nixlore.dev>
References: <336994@nixpkgs.nixlore.dev> <336994.patch.050689db307b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336994#discussion_r1729946603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2/default.nix b/pkgs/development/python-modules/psycopg2/default.nix
> @@ -37,7 +37,7 @@ buildPythonPackage rec {
>      # some linker flags are added but the linker ignores them because they're incompatible
>      # https://github.com/psycopg/psycopg2/blob/89005ac5b849c6428c05660b23c5a266c96e677d/setup.py
>      substituteInPlace setup.py \
> -      --replace "self.pg_config_exe = self.build_ext.pg_config" 'self.pg_config_exe = "${lib.getExe' buildPackages.postgresql "pg_config"}"'
> +      --replace "self.pg_config_exe = self.build_ext.pg_config" 'self.pg_config_exe = "${lib.getDev buildPackages.postgresql}/bin/pg_config"'

We should replace this with --replace-fail to be on the safe side
