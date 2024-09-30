From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rasterio: 1.3.11 -> 1.4.0
Date: Mon, 30 Sep 2024 11:53:05 +0000
Message-ID: <344664.rc1780975127@nixpkgs.nixlore.dev>
In-Reply-To: <344664.rc1779455626@nixpkgs.nixlore.dev>
References: <344664@nixpkgs.nixlore.dev> <344664.rc1779455626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344664#discussion_r1780975127
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -41,17 +42,13 @@ buildPythonPackage rec {
> [...]
> -    # remove useless import statement requiring distutils to be present at the runtime
> -    substituteInPlace rasterio/rio/calc.py \
> -      --replace-fail "from distutils.version import LooseVersion" ""
> -
>      # relax numpy dependency
>      substituteInPlace pyproject.toml \
> -      --replace-fail "numpy>=2.0.0,<3.0" "numpy"
> +      --replace-fail "numpy>=2" "numpy"

Doesn't work

```
ERROR Missing dependencies:
        numpy>=2
error: build of '/nix/store/rii8x21rwwm0lg8kyscjayipdvg04wm2-python3.12-rasterio-1.4.0.drv' on 'ssh-ng://im-builder' failed: builder for '/nix/store/rii8x21rwwm0lg8kyscjayipdvg04wm2-python3.12-rasterio-1.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > INFO:root:reading manifest template 'MANIFEST.in'
       > WARNING:root:warning: no previously-included files found matching '*.txt'
       > WARNING:root:warning: no previously-included files matching '*.tif' found under directory 'tests/data'
       > WARNING:root:warning: no files found matching '*.txt' under directory 'tests/data'
       > INFO:root:adding license file 'LICENSE.txt'
       > INFO:root:adding license file 'AUTHORS.txt'
       > INFO:root:writing manifest file 'rasterio.egg-info/SOURCES.txt'
       >
       > ERROR Missing dependencies:
       >     numpy>=2
```
