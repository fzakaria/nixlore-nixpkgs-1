From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qgis: pyqt5 with QtPositioning
Date: Sat, 19 Apr 2025 01:11:33 +0000
Message-ID: <399911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399911
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc: @svanderburg

Request to add a new package for `PyQt5`: QtPositioning

[python312Packages.pyqt5](https://search.nixos.org/packages?channel=24.11&show=python312Packages.pyqt5&from=0&size=50&sort=relevance&type=packages&query=python312+pyqt5) includes some Qt add-ons, but QtPositioning is currently missing.

The PyQt5 documentation lists the [QtPositioning module](https://www.riverbankcomputing.com/static/Docs/PyQt5/module_index.html#ref-module-index) as a top-level module under `PyQt5`.

The `PyQt5.QtPositioning` module is required in the following context, which currently raises the error `ModuleNotFoundError: No module named 'PyQt5.QtPositioning'`.

```nix
# shell.nix
let
  pkgs = import (fetchTarball {
    url = "https://releases.nixos.org/nixos/24.11/nixos-24.11.712091.3ffbbdbac056/nixexprs.tar.xz";
    sha256 = "sha256-aLs1i0qO0l42LDEXgWNwJ9zHGTp6y3wtYNeW+G7MOME=";
  }) {};

in pkgs.mkShell {
  packages = [
    pkgs.python312
    pkgs.python312Packages.pyqt5
    pkgs.qgis-ltr
  ];

  shellHook = ''
    export PYTHONPATH="${pkgs.qgis-ltr}/share/qgis/python:$PYTHONPATH"
  '';
}
```

To execute:
```
$ nix-shell shell.nix --run 'python -c "import qgis.core"'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399911
