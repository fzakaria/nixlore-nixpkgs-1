From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-pywebview-5.2.drv
Date: Fri, 08 Nov 2024 15:12:01 +0000
Message-ID: <353686.c2465002398@nixpkgs.nixlore.dev>
In-Reply-To: <353686@nixpkgs.nixlore.dev>
References: <353686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353686#issuecomment-2465002398
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if I did it wrong, but I can't seem to build jellyfin-mpv-shim using the following overlay:

@GGG-KILLER Instead of using `python-super.pywebview.overrideAttrs`, try using `python-super.pywebview.overridePythonAttrs`, that makes it work for me.

full reproducer
```nix
# flake.nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/4aa36568d413aca0ea84a1684d2d46f55dbabad7";

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          "${nixpkgs}/nixos/modules/virtualisation/lxc-container.nix"
          (
            { pkgs, ... }:
            {
              environment.etc."foobar".source = pkgs.jellyfin-mpv-shim;
            }
          )
          {
            nixpkgs.overlays = [
              (self: super: {
                python312 = super.python312.override {
                  packageOverrides = python-self: python-super: {
                    pywebview = python-super.pywebview.overridePythonAttrs (old: {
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
          }
        ];
      };
    };
}
```
Builds using:
```bash
nix build --log-format multiline --no-link --print-out-paths --print-build-logs -v .#nixosConfigurations.test.config.system.build.toplevel
```
