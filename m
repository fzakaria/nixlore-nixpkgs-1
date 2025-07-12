From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{o,p,q}*: migrate to pyproject = true
Date: Sat, 12 Jul 2025 16:54:55 +0000
Message-ID: <424370.rc2202821330@nixpkgs.nixlore.dev>
In-Reply-To: <424370.patch.ec6994d319f6@nixpkgs.nixlore.dev>
References: <424370@nixpkgs.nixlore.dev> <424370.patch.ec6994d319f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424370#discussion_r2202821330
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrseas/package.nix b/pkgs/by-name/py/pyrseas/package.nix
> @@ -39,7 +40,9 @@ python3Packages.buildPythonApplication rec {
> [...]
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [
> +  build-system = with python3Packages; [ setuptools ];
> +
> +  dependencies = with python3Packages; [
>      psycopg2
>      pytest

Is `pytest` really a dependency here?
