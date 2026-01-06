From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.androguard: fix 4.1.2
Date: Tue, 06 Jan 2026 21:40:05 +0000
Message-ID: <380276.rc2666382924@nixpkgs.nixlore.dev>
In-Reply-To: <380276.patch.3ef0b7d54955@nixpkgs.nixlore.dev>
References: <380276@nixpkgs.nixlore.dev> <380276.patch.3ef0b7d54955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380276#discussion_r2666382924
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
> @@ -21,9 +21,11 @@ buildPythonPackage rec {
> [...]
>    propagatedBuildInputs = [
> -    alembic
> +    (alembic.override { sqlalchemy = sqlalchemy_1_4; })
>      banal
> -    sqlalchemy
> +    # SQLAlchemy >= 2.0.0 is unsupported
> +    # https://github.com/pudo/dataset/issues/411
> +    sqlalchemy_1_4

This is not allowed:

> Only unversioned attributes (e.g. `pydantic`, but not `pypdantic_1`) can be included in dependencies, since due to `PYTHONPATH` limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.[^1]

[^1]: https://nixos.org/manual/nixpkgs/stable/#contributing-guidelines
