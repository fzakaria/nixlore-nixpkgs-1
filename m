From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixd
Date: Tue, 12 Mar 2024 01:40:18 +0000
Message-ID: <295195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295195
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

**nixd** currently depends on Nix 2.16, which is marked as insecure now due to CVE-2024-27297:

https://github.com/NixOS/nixpkgs/blob/1d14cc5182666516cfbb718a446ab88709dceb10/pkgs/top-level/all-packages.nix#L18176-L18179

### Build log

```
$ nix build nixpkgs/3030f185ba6a4bf4f18b87f345f104e6a6961f34#nixd
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixd-1.2.3'
         whose name attribute is located at /nix/store/nra828scc8qs92b9pxra5csqzffb6hpl-source/pkgs/stdenv/generic/make-derivation.nix:354:7

       … while evaluating attribute 'CXXFLAGS' of derivation 'nixd-1.2.3'

         at «none»:0: (source not available)

       error: Package ‘nix-2.16.2’ in /nix/store/nra828scc8qs92b9pxra5csqzffb6hpl-source/pkgs/tools/package-management/nix/default.nix:229 is marked as insecure, refusing to evaluate.


       Known issues:
        - CVE-2024-27297

       You can install it anyway by allowing this package, using the
       following methods:

       ...
```

### Notify maintainers

@inclyc @Ruixi-rebirth @marsam

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9, NixOS, 24.05 (Uakari), 24.05.20240309.3030f18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295195
