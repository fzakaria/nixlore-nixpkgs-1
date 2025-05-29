From: "Zeor-Xain" <Zeor-Xain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qgis: pyqt5 with QtPositioning
Date: Thu, 29 May 2025 01:02:40 +0000
Message-ID: <399911.c2917944322@nixpkgs.nixlore.dev>
In-Reply-To: <399911@nixpkgs.nixlore.dev>
References: <399911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399911#issuecomment-2917944322
X-GitHub-Login: Zeor-Xain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more complete way to configure the environment entirely through the `shell.nix`:

```nix
let
  nixpkgs = fetchTarball {
      url = "https://releases.nixos.org/nixos/24.11/nixos-24.11.712091.3ffbbdbac056/nixexprs.tar.xz";
      sha256 = "sha256-aLs1i0qO0l42LDEXgWNwJ9zHGTp6y3wtYNeW+G7MOME=";
    };
  pkgs = import nixpkgs { config = {}; overlays = []; }; # Remove any global settings or overrides


  # Get the QGIS package definition from nixpkgs
  qgis = pkgs.qgis;

  # Access the 'unwrapped' derivation exposed via passthru.
  # This unwrapped derivation is where the specific Python environment is defined.
  qgisUnwrapped = qgis.passthru.unwrapped;

  # Get the exact Python interpreter used for the build from 'qgisUnwrapped'
  qgisPython = qgisUnwrapped.py;

  # Get the list of Python packages used as build inputs from 'qgisUnwrapped'
  qgisPythonBuildInputs = qgisUnwrapped.pythonBuildInputs;

  # Complete python backend with qgis 
  qisBackendPython = [
    (qgisPython.withPackages (ps: with ps; [
        # Additional python packages from same python version
        vulture
    ]))
    pkgs.libsForQt5.full
    qgis
  ];

in

pkgs.mkShellNoCC {
  # Include the specific Python interpreter in the shell's environment.
  # Placing it here ensures this specific python executable is available.
  packages = [
    # My python and Qgis
    qisBackendPython
    
    # Other packages
    pkgs.hello
  ];

  # Include the Python build dependency packages.
  # Nix ensures these packages are available to the python interpreter
  # in this shell (e.g., in its site-packages).
  buildInputs = [
    qgisPythonBuildInputs
  ];

  shellHook = ''
    # Setting up PYTHONPATH
    export PYTHONPATH="${pkgs.qgis}/share/qgis/python:$PYTHONPATH"
    export PYTHONPATH="${pkgs.qgis}/share/qgis/python/plugins:$PYTHONPATH"

    # Setting up LD_LIBRARY_PATH
    export LD_LIBRARY_PATH="${pkgs.qgis}/lib"
    
    # To 'processing' without screen
    export QT_QPA_PLATFORM="offscreen"
    
    echo "Entering the QGIS build Python environment."
    echo "Using Python: $(which python)"
    echo "Python version: $(python --version)"
    echo "You have access to the Python libraries used in the QGIS build, such as:"
    python -c "import numpy; print(' - numpy')" || echo " - numpy (Not found/error)"
    python -c "import PyQt5; print(' - PyQt5')" || echo " - PyQt5 (Not found/error)"
    python -c "import osgeo.gdal; print(' - osgeo.gdal')" || echo " - osgeo.gdal (Not found/error)"
    echo ""
    echo "To exit, type 'exit'."
  '';
}
```

Success on test:

```bash
NIX_BUILD_SHELL=/bin/bash nix-shell shell.nix --pure --run 'python -c "import qgis.core"'
```
