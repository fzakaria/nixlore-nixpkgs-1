From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Wed, 18 Jun 2025 20:03:50 +0000
Message-ID: <409698.rc2155402475@nixpkgs.nixlore.dev>
In-Reply-To: <409698.rc2145923425@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev> <409698.rc2145923425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#discussion_r2155402475
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
> @@ -35,21 +36,24 @@ buildPythonPackage rec {
>        substituteInPlace setup.py \
>          --replace-fail "ParallelCompile()" 'ParallelCompile("NIX_BUILD_CORES")' \
>          --replace-fail "define_macros.extend([('DUCKDB_EXTENSION_AUTOLOAD_DEFAULT', '1'), ('DUCKDB_EXTENSION_AUTOINSTALL_DEFAULT', '1')])" "pass"
> +
> +      substituteInPlace pyproject.toml \
> +        --replace-fail 'setuptools_scm>=6.4,<8.0' 'setuptools_scm'

Turns out they had some build issue that caused them to set the upper bound: https://github.com/duckdb/duckdb/commit/13db15bf7da7f4c6f49e4168d42698bec9e1618f
