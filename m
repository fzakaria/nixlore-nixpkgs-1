From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rasterio: 1.3.9 -> 1.3.10
Date: Wed, 17 Apr 2024 12:14:44 +0000
Message-ID: <304358.c2061121139@nixpkgs.nixlore.dev>
In-Reply-To: <304358@nixpkgs.nixlore.dev>
References: <304358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304358#issuecomment-2061121139
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can reproduce
```
[nix-shell:~/.cache/nixpkgs-review/pr-304358-2]$ results/python312Packages.rasterio/bin/rio --version
1.3.10

[nix-shell:~/.cache/nixpkgs-review/pr-304358-2]$ results/python311Packages.rasterio/bin/rio --version
Traceback (most recent call last):
  File "/nix/store/wp97ipbnckw35gbcklxkpl9m33rl8kp8-python3.11-rasterio-1.3.10/bin/.rio-wrapped", line 6, in <module>
    from rasterio.rio.main import main_group
  File "/nix/store/gpnzdi73m7wyn113c4rd9xab6n6x50di-python3.12-rasterio-1.3.10/lib/python3.12/site-packages/rasterio/__init__.py", line 28, in <module>
    from rasterio._version import gdal_version, get_geos_version, get_proj_version
ModuleNotFoundError: No module named 'rasterio._version'
```
BUT this works
```
nix-build -A python311Packages.rasterio
/nix/store/z0hdrrq6f5mfgnn7zkifwaw0kjj4vb7q-python3.11-rasterio-1.3.10

./result/bin/rio --version
1.3.10
```
How is this possible ?
