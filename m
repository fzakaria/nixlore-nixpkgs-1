From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xdg-utils (aarch64-linux cross)
Date: Thu, 29 Feb 2024 19:11:48 +0000
Message-ID: <292393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292393
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A pkgsCross.aarch64-multiplatform.xdg-utils -j1 --cores 16`

### Build log
A lot of similar failures via `binlore`/`yallback`/`resholve`.
```
building '/nix/store/7qdf9vjpizykfkwz7jfrdl9vvkp9d7sv-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18-binlore.drv'...
generating binlore for /nix/store/7731h00maa974hx6hd1pa2cac14l3lii-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18 by running:
/nix/store/g9cip59gy4vips6wfgnn8k0ds6ycw6ba-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara --scan-list --recursive /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yar <(printf '%s\n' /nix/store/7731h00maa974hx6hd1pa2cac14l3lii-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18/{bin,lib,libexec}) | /nix/store/6f8b71wahxqn95013rrbji8j7x44zl0n-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/yallback /nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 21: /nix/store/g9cip59gy4vips6wfgnn8k0ds6ycw6ba-yara-aarch64-unknown-linux-gnu-4.4.0/bin/yara: cannot execute binary file: Exec format error
/nix/store/6f8b71wahxqn95013rrbji8j7x44zl0n-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 4: shopt: progcomp: invalid shell option name
/nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/f1j59l21z68vr1ds4garm518czs328nc-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
/nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 8: /nix/store/f1j59l21z68vr1ds4garm518czs328nc-coreutils-aarch64-unknown-linux-gnu-9.4/bin/mktemp: cannot execute binary file: Exec format error
/nix/store/6f8b71wahxqn95013rrbji8j7x44zl0n-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: compgen: command not found
/nix/store/6f8b71wahxqn95013rrbji8j7x44zl0n-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 31: /nix/store/f1j59l21z68vr1ds4garm518czs328nc-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
/nix/store/6f8b71wahxqn95013rrbji8j7x44zl0n-yallback-aarch64-unknown-linux-gnu-0.2.0/bin/.yallback-wrapped: line 159: /nix/store/f1j59l21z68vr1ds4garm518czs328nc-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
/nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 54: /nix/store/f1j59l21z68vr1ds4garm518czs328nc-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
/nix/store/pj1yyp67mw43x0wib284ywgifll6rink-source/execers.yall: line 55: /nix/store/f1j59l21z68vr1ds4garm518czs328nc-coreutils-aarch64-unknown-linux-gnu-9.4/bin/sort: cannot execute binary file: Exec format error
note: keeping build directory '/var/buildroot/nix-build-xdg-user-dirs-aarch64-unknown-linux-gnu-0.18-binlore.drv-3'
```
### Additional context
1. `xdg-utils` depends on procmail, which also fail to cross-build
2. Following change fix some issues, but uncover more `resholve` stuff
```diff
diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
index 54ea108b7d46..ecc4399a4641 100644
--- a/pkgs/development/tools/analysis/binlore/default.nix
+++ b/pkgs/development/tools/analysis/binlore/default.nix
@@ -1,8 +1,7 @@
 { lib
 , fetchFromGitHub
 , runCommand
-, yallback
-, yara
+, buildPackages
 }:
 
 /* TODO/CAUTION:
@@ -27,6 +26,7 @@ that down will almost certainly mean reworking the API.
 */
 
 let
+  inherit (buildPackages) yara yallback;
   src = fetchFromGitHub {
     owner = "abathur";
     repo = "binlore";
```
### Notify maintainers

/cc @K900
also /cc @emilylange because it affecting chromium cross-build (sorry for bothering you)

### Metadata
Verified on  575147aed746e3230b46795176e50645b8fe8387 (origin/master, origin/HEAD)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292393
