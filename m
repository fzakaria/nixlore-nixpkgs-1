From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wslink: init at 2.3.4
Date: Sun, 15 Jun 2025 03:55:57 +0000
Message-ID: <416458.rc2147417104@nixpkgs.nixlore.dev>
In-Reply-To: <416458.rc2147402247@nixpkgs.nixlore.dev>
References: <416458@nixpkgs.nixlore.dev> <416458.rc2147402247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416458#discussion_r2147417104
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wslink/default.nix b/pkgs/development/python-modules/wslink/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # add missing version string to dist-info
> +  postPatch = ''
> +    sed -i "/name *= */a\    version='${version}'," python/setup.py
> +  '';
> +
> +  preConfigure = ''
> +    cd python
> +  '';

Looks good in this case. However setting sourceRoot to subdir will not always work when the setup.py script requires files out of the subdir. e.g.  in python3Packages.fenics-dolfinx,
https://github.com/NixOS/nixpkgs/blob/fd487183437963a59ba763c0cc4f27e3447dd6dd/pkgs/development/python-modules/fenics-dolfinx/default.nix#L71-L73
pyproject wants to install a license file under ${src} out of ${src}/python,
https://github.com/FEniCS/dolfinx/blob/3be58ec98d266dcae6d57e16c725fa3328dd20d2/python/pyproject.toml#L61
thus setting sourceRoot = "${src.name}/python" will fail the build of python3Packages.fenics-dolfinx.
