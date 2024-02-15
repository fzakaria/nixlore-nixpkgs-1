From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph
Date: Thu, 15 Feb 2024 02:29:58 +0000
Message-ID: <288936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288936
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. git checkout ``f9d39fb9aff0efee4a3d5f4a6d7c17701d38a1d8``
2. nix build .#ceph

### Build log
```
error: builder for '/nix/store/pqh7hfnqbrs9812j8ripl1081rarvvgz-python3.10-cryptography-40.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: patchPhase
       > applying patch /nix/store/46rxbbvl2l3mrxb50y9rzy7ahgx0lraj-d741901dddd731895346636c0d3556c6fa51fbe6.patch
       > patching file tests/hazmat/primitives/test_aead.py
       > Hunk #1 FAILED at 56.
       > Hunk #2 FAILED at 197.
       > Hunk #3 FAILED at 378.
       > Hunk #4 FAILED at 525.
       > Hunk #5 FAILED at 700.
       > Hunk #6 FAILED at 844.
       > 6 out of 6 hunks FAILED -- saving rejects to file tests/hazmat/primitives/test_aead.py.rej
       For full logs, run 'nix log /nix/store/pqh7hfnqbrs9812j8ripl1081rarvvgz-python3.10-cryptography-40.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/n07pa6agb3ccwvv3hgw3h77mlckniky5-python3-3.10.13-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/da0wg3d74m9dy48j32lhsvcaihw77slb-ceph-18.2.1.drv' failed to build
```
### Additional context

Broken since last staging-next merge https://github.com/NixOS/nixpkgs/commit/7d2eb73e4308bb292d5cab147f2fa45f646a5cb0

### Notify maintainers

@adevress @alexanderkjeldaas @johanot @krav

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.16, NixOS, 24.05 (Uakari), 24.05.20240211.f9d39fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288936
