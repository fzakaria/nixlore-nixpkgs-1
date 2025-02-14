From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible_2_16: fix build, ansible_2_17: use correct version
Date: Fri, 14 Feb 2025 16:19:56 +0000
Message-ID: <381523.rc1956407012@nixpkgs.nixlore.dev>
In-Reply-To: <381523.patch.429299c5705e@nixpkgs.nixlore.dev>
References: <381523@nixpkgs.nixlore.dev> <381523.patch.429299c5705e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381523#discussion_r1956407012
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
> @@ -49,8 +49,14 @@ buildPythonPackage rec {
> [...]
> +    SETUPTOOLS_PATTERN='"setuptools[0-9 <>=.,]+"'
> +    PYPROJECT=$(cat pyproject.toml)
> +    if [[ "$PYPROJECT" =~ $SETUPTOOLS_PATTERN ]]; then
> +      echo "setuptools replace: ''${BASH_REMATCH[0]}"
> +      echo "''${PYPROJECT//''${BASH_REMATCH[0]}/'"setuptools"'}" > pyproject.toml
> +    else
> +      exit 2
> +    fi

If you want to, the “extra proper” way to do this would be actual parsing
```py
from packaging.requirements import Requirement
from pathlib import Path
import tomlkit

pyPrjPath = Path("pyproject.toml")
pyProject = tomlkit.load(pyPrjPath.open())

for i, s in enumerate(pyProject['build-system']['requires']):
    req = Requirement(s)  # Parse a PEP 508 dependency specifier
    if req.name == "setuptools":
        print(f"Rewriting '{req}'")
        pyProject['build-system']['requires'][i] = "setuptools"

tomlkit.dump(pyProject, pyPrjPath.open("w"))
```
It would require adding `packaging` and `tomlkit` as build-time dependencies, but that's no big issue IMO
