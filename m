From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't override Python when used with `withPackages` or `buildEnv`
Date: Fri, 13 Sep 2024 05:01:54 +0000
Message-ID: <341482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341482
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am overriding the CFLAGS of a Python interpreter.
```nix
{
  pkgs ?
    import (builtins.fetchTarball {
      name = "nixos-24.05";
      url = https://github.com/NixOS/nixpkgs/archive/24.05.tar.gz;
    }) {
      overlays = [
        (self: super: {
          pythonBindNow = super.python3.overrideAttrs (_: {
            # name = "python-now";
            NIX_CFLAGS_COMPILE = "-Wl,-z,now";
            doCheck = false;
          });
        })
      ];
    },
}:
pkgs.pythonBindNow
```
When I do this, there is correctly the `BIND_NOW` attribute.
```console
nix-build python-bindnow-simple.nix
/nix/store/zzcxs2fpc19f5k36rvjp8j2xgkcqkld1-python3-3.11.9

readelf -a ./result/bin/python3 | grep BIND
 0x000000000000001e (FLAGS)              BIND_NOW
```
When I combine this with either `withPackages` or `buildEnv` it seems to be **not be** picking up the custom python
```nix
{
  pkgs ?
    import (builtins.fetchTarball {
      name = "nixos-24.05";
      url = https://github.com/NixOS/nixpkgs/archive/24.05.tar.gz;
    }) {
      overlays = [
        (self: super: {
          pythonBindNow = super.python3.overrideAttrs (_: {
            # name = "python-now";
            NIX_CFLAGS_COMPILE = "-Wl,-z,now";
            doCheck = false;
          });
        })
      ];
    },
}:
(pkgs.pythonBindNow.override {
  packageOverrides = python-self: python-super: {
    pyperformance = python-super.buildPythonPackage rec {
      pname = "pyperformance";
      version = "1.11.0";
      format = "pyproject";
      src = pkgs.fetchPypi {
        inherit pname version;
        sha256 = "sha256-AKT07QiCLhmTmupfM3WDrStPs8Kls/+ReuTf7RWkqYQ=";
      };
      nativeBuildInputs = [python-super.setuptools python-super.pyperf];
    };
  };
})
.withPackages (pp: with pp; [pp.pyperformance])
```
```console
nix-build python-bindnow.nix
/nix/store/9v38hrdwcgn7gi6clwl8l18ssp28bib7-python3-3.11.9-env
readelf -a ./result/bin/python3 | grep BIND
# nothing!
```
### Expected behavior
I expect the same python to carry through to the `withPackages`

### Notify maintainers

@hexa
@natsukium

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341482
