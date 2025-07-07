From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Mon, 07 Jul 2025 14:07:21 +0000
Message-ID: <409698.rc2190222398@nixpkgs.nixlore.dev>
In-Reply-To: <409698.rc2145923425@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev> <409698.rc2145923425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#discussion_r2190222398
X-GitHub-Login: nolith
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

Hello, my I ask a few questions for my own understanding and learning? 

Was this change necessary due to failures on a specific architecture?

When I attempted this update, I only encountered problems with `test/issues/general/test_17757.test`, and there was no need to modify other parts of the derivation. At least on aarch64 linux and macOS.

Additionally, there is an excluded test, which is linked to an upstream issue that has now been closed, and the test passes. When should we take care of this type of cleanup? (I'm talking about `test/sql/copy/file_size_bytes.test`)
