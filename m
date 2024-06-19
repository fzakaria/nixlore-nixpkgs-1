From: "dwinkler1" <dwinkler1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rPackages.unigd
Date: Wed, 19 Jun 2024 05:32:01 +0000
Message-ID: <320940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320940
X-GitHub-Login: dwinkler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build  `nix-shell -p rPackages.unigd`

### Build log
```
error: builder for '/nix/store/872yyg613gwsa675nqgiwcrwh9vqgss2-r-unigd-0.1.0.drv' failed with exit code 1;
       last 25 log lines:
       > 3: Setting LC_MESSAGES failed, using "C"
       > 4: Setting LC_MONETARY failed, using "C"
       > ** help
       > *** installing help indices
       > *** copying figures
       > ** building package indices
       > During startup - Warning messages:
       > 1: Setting LC_CTYPE failed, using "C"
       > 2: Setting LC_TIME failed, using "C"
       > 3: Setting LC_MESSAGES failed, using "C"
       > 4: Setting LC_MONETARY failed, using "C"
       > ** installing vignettes
       > ** testing if installed package can be loaded from temporary location
       > During startup - Warning messages:
       > 1: Setting LC_CTYPE failed, using "C"
       > 2: Setting LC_TIME failed, using "C"
       > 3: Setting LC_MESSAGES failed, using "C"
       > 4: Setting LC_MONETARY failed, using "C"
       > Error: package or namespace load failed for 'unigd' in dyn.load(file, DLLpath = DLLpath, ...):
       >  unable to load shared object '/nix/store/jsi6zdlaz9z7f3k516zmd9kz0d9n960p-r-unigd-0.1.0/library/00LOCK-unigd/00new/unigd/libs/unigd.so':
       >   dlopen(/nix/store/jsi6zdlaz9z7f3k516zmd9kz0d9n960p-r-unigd-0.1.0/library/00LOCK-unigd/00new/unigd/libs/unigd.so, 0x0006): symbol not found in flat namespace '_cairo_arc'
       > Error: loading failed
       > Execution halted
       > ERROR: loading failed
       > * removing '/nix/store/jsi6zdlaz9z7f3k516zmd9kz0d9n960p-r-unigd-0.1.0/library/unigd'
       For full logs, run 'nix log /nix/store/872yyg613gwsa675nqgiwcrwh9vqgss2-r-unigd-0.1.0.drv'.
```
### Additional context

Tried manually installing `cairo.dev` but also did not help

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `/nix/store/9x0r2j532bb2fcwiz7bpfvkwypvwkf36-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320940
