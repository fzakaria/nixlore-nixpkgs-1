From: "karb94" <karb94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.tables
Date: Sat, 27 Jan 2024 00:41:31 +0000
Message-ID: <284146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284146
X-GitHub-Login: karb94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
```
{
  inputs = { nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable"; };
  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      pythonPkgs = p: [ p.tables ];
      myPython = pkgs.python3.withPackages pythonPkgs;
    in {
      devShells.${system}.default = pkgs.mkShell { buildInputs = [ myPython ]; };
    };
}
```

### Build log

```
error: builder for '/nix/store/4mgnlbpgs56x26ss25620i9yqmpr0fza-python3.11-tables-3.9.2.drv' failed with exit code 1;
       last 10 log lines:
       > patching file tables/utilsextension.pyx
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 5 out of 5 hunks ignored -- saving rejects to file tables/utilsextension.pyx.rej
       > patching file tables/vlarray.py
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 2 out of 2 hunks ignored -- saving rejects to file tables/vlarray.py.rej
       For full logs, run 'nix log /nix/store/4mgnlbpgs56x26ss25620i9yqmpr0fza-python3.11-tables-3.9.2.drv'.
error: 1 dependencies of derivation '/nix/store/f94nw2iabr0wb76bcnf3dri9i33pi4va-python3-3.11.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v5b7v86xlj5aiqz613wgcr2i9kzm8ay0-nix-shell-env.drv' failed to build
```

### Additional context
I was trying to build `python311Packages.pandas-stubs` which depends on this package.

### Notify maintainers
@drewrisinger

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284146
