From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyrefly: init at 0.17.1
Date: Sun, 01 Jun 2025 22:20:05 +0000
Message-ID: <412863.rc2119658247@nixpkgs.nixlore.dev>
In-Reply-To: <412863.patch.b92f1fdc226d@nixpkgs.nixlore.dev>
References: <412863@nixpkgs.nixlore.dev> <412863.patch.b92f1fdc226d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412863#discussion_r2119658247
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  maturin,
> +}:
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "pyrefly";
> +  version = "0.17.1";
> +  format = "pyproject";
> +
> +  src = fetchPypi {

We should probably add a comment explaining why we're pulling from the PyPI source (i.e. the source repo doesn't have a lockfile while the PyPI one does) since this is *unusual* for Nixpkgs
