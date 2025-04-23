From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qgis: pyqt5 with QtPositioning
Date: Wed, 23 Apr 2025 01:03:05 +0000
Message-ID: <399911.c2822809210@nixpkgs.nixlore.dev>
In-Reply-To: <399911@nixpkgs.nixlore.dev>
References: <399911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399911#issuecomment-2822809210
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Observing that the `PyQt5` derivation in nixpkgs has the option [withLocation](https://github.com/NixOS/nixpkgs/blob/ebe4301cbd8f81c4f8d3244b3632338bbeb6d49c/pkgs/development/python-modules/pyqt/5.x.nix#L197) pointing to "PyQt5.QtPositioning", using override on the package results in success.

shell.nix for QGIS with external Python module working correctly:

```nix
# shell.nix
let
  nixpkgs = fetchTarball {
      url = "https://releases.nixos.org/nixos/24.11/nixos-24.11.712091.3ffbbdbac056/nixexprs.tar.xz";
      sha256 = "sha256-aLs1i0qO0l42LDEXgWNwJ9zHGTp6y3wtYNeW+G7MOME=";
    };
  pkgs = import nixpkgs { config = {}; overlays = []; };

in pkgs.mkShellNoCC {
  packages = [
    (pkgs.python311Packages.pyqt5.override {
          withLocation = true;
          withSerialPort = true;
    })

    pkgs.qgis-ltr
  ];

  shellHook = ''
    export PYTHONPATH="${pkgs.qgis-ltr}/share/qgis/python:$PYTHONPATH"
  '';
}
```

No errors on test:
```bash
$ NIX_BUILD_SHELL=/bin/bash nix-shell shell.nix --run 'python -c "from qgis.core import *"'
```
