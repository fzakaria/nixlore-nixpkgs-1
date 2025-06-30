From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dbeaver-bin: remove bundled jre on darwin
Date: Mon, 30 Jun 2025 13:50:29 +0000
Message-ID: <421252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421252
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the bundled JRE environment on darwin.

Closure size: 160854960 (~153MB) -> 100268000 (~95MB)

https://github.com/user-attachments/assets/5eae79c3-8715-44fa-87e3-a022aacb0cd2

startup log
```console
› ./result/bin/dbeaver
WARNING: Using incubator modules: jdk.incubator.vector
> Start DBeaver Application Standalone [org.jkiss.dbeaver.ui.app.standalone 25.1.1.202506221557]
> Start Eclipse Jobs Mechanism [org.eclipse.core.jobs 3.15.600.v20250513-1234]
> Start Eclipse IDE UI Application [org.eclipse.ui.ide.application 1.5.700.v20250514-1719]
> Start DBeaver Command Line Model [org.jkiss.dbeaver.model.cli 1.0.2.202506221557]
> Start Eclipse IDE UI [org.eclipse.ui.ide 3.22.600.v20250523-1502]
> Start DBeaver Model Registry [org.jkiss.dbeaver.registry 1.0.151.202506221557]
> Start jna [com.sun.jna 5.17.0.v20250316-1700]
> Start DBeaver UI Editors - Base [org.jkiss.dbeaver.ui.editors.base 1.0.157.202506221557]
> Start DBeaver UI [org.jkiss.dbeaver.ui 5.1.172.202506221557]
> Start Expression Language [org.eclipse.core.expressions 3.9.400.v20240413-1529]
> Start DBeaver Usage Statistics [org.jkiss.dbeaver.ui.statistics 1.0.53.202506221557]
> Start DBeaver UI Editors - Connections [org.jkiss.dbeaver.ui.editors.connection 1.0.148.202506221557]
> Start DBeaver Desktop Application Core [org.jkiss.dbeaver.core 25.1.1.202506221557]
2025-06-30 21:52:19.360 - DBeaver 25.1.1.202506221557 is starting
2025-06-30 21:52:19.360 - OS: Mac OS X 15.4.1 (aarch64)
2025-06-30 21:52:19.360 - Java version: 21.0.4 by Azul Systems, Inc. (64bit)
2025-06-30 21:52:19.360 - Install path: '/nix/store/gwfhvnrg13h5snxb8zsj0n3gbynsi6kl-dbeaver-bin-25.1.1/Applications/dbeaver.app/Contents/Eclipse'
2025-06-30 21:52:19.361 - Instance path: 'file:/Users/yzx9/Library/DBeaverData/workspace6/'
2025-06-30 21:52:19.361 - Memory available 66Mb/1024Mb
2025-06-30 21:52:19.367 - Create display
2025-06-30 21:52:19.533 - Initialize desktop platform...
2025-06-30 21:52:19.599 - BounceCastle bundle found. Use JCE provider BC
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421252
base-commit: 63f04ed69c86f274fd3243c41f32f01cfb935b86
