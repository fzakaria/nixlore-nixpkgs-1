From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pythonImportsCheckHook: doesn't work with .pth files
Date: Fri, 16 Feb 2024 17:55:22 +0000
Message-ID: <289340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289340
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The scope is tentative. TLDR: putting `.pth` files in site-packages is fine for the python repl produced by `python3.withPackages`, but not for `pythonImportsCheck`, see below

### Steps To Reproduce
```
❯ cat pythonimportscheck-pth.nix
{ dontUsePythonImportsCheck ? false }:

with import <nixpkgs> { };

(xpr: python3.withPackages (ps: [ (ps.callPackage xpr { }) ]))
  ({ buildPythonPackage, python }:

  buildPythonPackage {
    pname = "repro";
    version = "0.0.0";
    format = "other";

    dontUnpack = true;
    dontBuild = true;
    installPhase = ''
      mkdir -p $out/${python.sitePackages}/wrapping_module/my_module
      touch $out/${python.sitePackages}/wrapping_module/my_module/__init__.py
      echo "wrapping_module" > $out/${python.sitePackages}/extra_path.pth
    '';

    inherit dontUsePythonImportsCheck;
    pythonImportsCheck = [ "my_module" ];
  })
❯ nix shell -f pythonimportscheck-pth.nix --command python -c "import my_module"
...
       > ModuleNotFoundError: No module named 'my_module'
       For full logs, run 'nix log /nix/store/6yavz6xdg8cdcgpjcc50lfn0m3vv9lvz-python3.11-repro-0.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/2fiagxma8h58wg9z2ssi7h4wbzcvw2lg-python3-3.11.7-env.drv' failed to build
❯ nix shell -f pythonimportscheck-pth.nix --arg dontUsePythonImportsCheck true --command python -c "import my_module"
❯
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
❯ nix flake metadata nixpkgs
Resolved URL:  path:/nix/store/3qsyy1d9wlxy0zaa5l27nwis7cjf93qs-source?lastModified=1707092692&narHash=sha256-ZbHsm%2BmGk/izkWtT4xwwqz38fdlwu7nUUKXTOmm4SyE%3D&rev=faf912b086576fd1a15fca610166c98d47bc667e
Locked URL:    path:/nix/store/3qsyy1d9wlxy0zaa5l27nwis7cjf93qs-source?lastModified=1707092692&narHash=sha256-ZbHsm%2BmGk/izkWtT4xwwqz38fdlwu7nUUKXTOmm4SyE%3D&rev=faf912b086576fd1a15fca610166c98d47bc667e
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/3qsyy1d9wlxy0zaa5l27nwis7cjf93qs-source
Revision:      faf912b086576fd1a15fca610166c98d47bc667e
Last modified: 2024-02-05 00:24:52
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289340
