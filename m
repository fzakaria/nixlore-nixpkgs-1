From: "ironhak" <ironhak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: pter
Date: Tue, 24 Jun 2025 09:42:21 +0000
Message-ID: <419502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419502
X-GitHub-Login: ironhak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello... Was wondering if it's possible to make a package for https://github.com/vonshednob/pter

Currently I'm using this `shell.nix`:
```
with import <nixpkgs> { };

mkShell {
  name    = "impurePythonEnv";
  venvDir = "./.venv";

  buildInputs = [
    (with python312Packages; [
      numpy
      requests
      venvShellHook
      pyqt5
    ])
    # Libraries in order to use the qt interface for pter
    libGL libGLU
    stdenv.cc.cc.lib
    qt5.full
  ];

  postVenvCreation = ''
    unset SOURCE_DATE_EPOCH
  '';

  postShellHook = ''
    unset SOURCE_DATE_EPOCH
    pip install --upgrade pip
    pip install --upgrade pter
    pip install --upgrade PyQt5
    pter -u
    clear
  '';
}
```
If some one can package this, it would be great. Thanks everyone for the amazing work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419502
