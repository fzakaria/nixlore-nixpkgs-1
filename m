From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlalchemy-json: init at 0.7.0
Date: Tue, 06 Aug 2024 14:36:22 +0000
Message-ID: <268117.rc1705657280@nixpkgs.nixlore.dev>
In-Reply-To: <268117.patch.f35cbb2896e5@nixpkgs.nixlore.dev>
References: <268117@nixpkgs.nixlore.dev> <268117.patch.f35cbb2896e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268117#discussion_r1705657280
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-json/default.nix b/pkgs/development/python-modules/sqlalchemy-json/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +let
> +  version = "0.7.0";
> +in buildPythonPackage {
> +  pname = "sqlalchemy-json";
> +  inherit version;
> +

Could you set `pyproject = true;` (and probably you'll also need `build-system = [ setuptools ];`? This is supposed to become the default apparently and pyproject will safely fallback to `setup.py`.
