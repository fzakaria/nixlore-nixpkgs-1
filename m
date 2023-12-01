From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.38.0 -> 1.40.0
Date: Fri, 01 Dec 2023 03:26:44 +0000
Message-ID: <269658.rc1411559711@nixpkgs.nixlore.dev>
In-Reply-To: <269658.patch.207d3c40815c@nixpkgs.nixlore.dev>
References: <269658@nixpkgs.nixlore.dev> <269658.patch.207d3c40815c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269658#discussion_r1411559711
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -46,10 +48,13 @@ buildPythonPackage rec {
> [...]
> -      --replace "wheel==0.38.1" "wheel>=0.37.1"
> +      --replace "setuptools-scm==8.0.4" "setuptools-scm" \
> +      --replace "wheel==0.41.2" "wheel"
> +
> +    substituteInPlace pyproject.toml \
> +      --replace 'requires = ["setuptools==68.2.2", "setuptools-scm==8.0.4", "wheel==0.41.2", "auditwheel==5.4.0"]' \
> +                'requires = ["setuptools", "setuptools-scm", "wheel", "auditwheel"]' \
> +      --replace 'version_file = "playwright/_repo_version.py"' ""

@phaer Why are we removing the `version_file` definition now? It seems like it's still required by `playwright/_impl/_driver.py`:
https://github.com/microsoft/playwright-python/blame/f371be968607ed2fa8affc75e6fed19179ccf2e9/playwright/_impl/_driver.py#L21
```python
# ...
import playwright
from playwright._repo_version import version


def compute_driver_executable() -> Path:
# ...
```
and when I try to check `jupyterhub` with `pytest`, it fails with `ModuleNotFoundError: No module named 'playwright._repo_version'`.
