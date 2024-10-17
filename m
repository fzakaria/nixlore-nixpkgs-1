From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lcov-cobertura is missing a dependency on distutils
Date: Thu, 17 Oct 2024 17:34:45 +0000
Message-ID: <349331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349331
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```ShellSession
$ nix run nixpkgs#python3Packages.lcov-cobertura
Traceback (most recent call last):
  File "/nix/store/i4a4asfarhffj9rsaghmiq8a81zll34n-python3.12-lcov-cobertura-2.0.2/bin/.lcov_cobertura-wrapped", line 6, in <module>
    from lcov_cobertura.lcov_cobertura import main
  File "/nix/store/i4a4asfarhffj9rsaghmiq8a81zll34n-python3.12-lcov-cobertura-2.0.2/lib/python3.12/site-packages/lcov_cobertura/lcov_cobertura.py", line 21, in <module>
    from distutils.spawn import find_executable
ModuleNotFoundError: No module named 'distutils'

```
### Steps To Reproduce
Steps to reproduce the behavior:
1. See above

### Expected behavior
It should run successfully.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@mweinelt
@wucke13

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - channels(root): `"nixos"`
 - channels(jkolb): `""`
 - nixpkgs: `/nix/store/rs4fjbnw4qx7ns2hzzrz2iz52va7vs5z-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349331
