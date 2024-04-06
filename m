From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rasterio: don't propagate setuptools
Date: Sat, 06 Apr 2024 18:38:18 +0000
Message-ID: <302154.c2041163283@nixpkgs.nixlore.dev>
In-Reply-To: <302154@nixpkgs.nixlore.dev>
References: <302154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302154#issuecomment-2041163283
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will address failure of `python312Packages.rasterio` in this PR as well.

`python312Packages.rasterio` is failing on `LooseVersion` which looks unused (and this import statement is not present in rasterio master branch). I'll try to remove it in `postPatch` phase.
```
rasterio> /nix/store/vsavc6ipf8jxw1agzgp4pj329ayq287z-python3.12-rasterio-1.3.9/lib/python3.12/site-packages/rasterio/rio/calc.py:7: in <module>
rasterio>     from distutils.version import LooseVersion
rasterio> E   ModuleNotFoundError: No module named 'distutils'
```
