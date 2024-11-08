From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-pywebview-5.2.drv
Date: Fri, 08 Nov 2024 14:36:52 +0000
Message-ID: <353686.c2464919736@nixpkgs.nixlore.dev>
In-Reply-To: <353686@nixpkgs.nixlore.dev>
References: <353686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353686#issuecomment-2464919736
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if I did it wrong, but I can't seem to build jellyfin-mpv-shim using the following overlay:
```nix
  nixpkgs.overlays = [
    (self: super: {
      python312 = super.python312.override {
        packageOverrides = python-self: python-super: {
          pywebview = python-super.pywebview.overrideAttrs (old: {
            checkPhase = ''
              # Cannot create directory /homeless-shelter/.... Error: FILE_ERROR_ACCESS_DENIED
              export HOME=$TMPDIR
              # QStandardPaths: XDG_RUNTIME_DIR not set
              export XDG_RUNTIME_DIR=$HOME/xdg-runtime-dir
              cat > tests/run.sh <<"END"
              #!/usr/bin/env bash
              export PYWEBVIEW_LOG=debug
              python3 -m pytest --deselect tests/test_js_api.py::test_concurrent
              END
              patchShebangs tests/run.sh
              wrapQtApp tests/run.sh
              xvfb-run -s '-screen 0 800x600x24' tests/run.sh
            '';
          });
        };
      };

      python312Packages = self.python312.pkgs;
    })
  ];
```
