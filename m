From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: botan on x86_64-darwin
Date: Fri, 09 Aug 2024 16:28:15 +0000
Message-ID: <333492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333492
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `botan` on `x86_46_darwin`

### Build log
```
src/cli/sandbox.cpp:18:13: error: 'sandbox.h' file not found with <angled> include; use "quotes" instead
   #include <sandbox.h>
            ^~~~~~~~~~~
            "sandbox.h"
src/cli/sandbox.cpp:104:9: error: no member named 'sandbox_init' in the global namespace
   if(::sandbox_init(kSBXProfileNoWriteExceptTemporary, SANDBOX_NAMED, nullptr) < 0) {
      ~~^
src/cli/sandbox.cpp:104:22: error: use of undeclared identifier 'kSBXProfileNoWriteExceptTemporary'
   if(::sandbox_init(kSBXProfileNoWriteExceptTemporary, SANDBOX_NAMED, nullptr) < 0) {
                     ^
src/cli/sandbox.cpp:104:57: error: use of undeclared identifier 'SANDBOX_NAMED'
   if(::sandbox_init(kSBXProfileNoWriteExceptTemporary, SANDBOX_NAMED, nullptr) < 0) {
                                                        ^
4 errors generated.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

cc @7c6f434c @thillux

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240804.cb9a96f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333492
