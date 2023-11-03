From: "0z13" <0z13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/opensearch: link plugins from opensearch package
Date: Fri, 03 Nov 2023 10:08:02 +0000
Message-ID: <265193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265193
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm interested in using the opensearch module, and found that these plugins from the `opensearch`  package are not being linked:
```
$ nix-build -A opensearch
/nix/store/gjn8sd0am926nxcdwwzpxpgr6p6j9gh0-opensearch-2.11.0

$ ls /nix/store/gjn8sd0am926nxcdwwzpxpgr6p6j9gh0-opensearch-2.11.0/plugins/
opensearch-alerting                   opensearch-ml                    opensearch-sql
opensearch-anomaly-detection          opensearch-neural-search
opensearch-asynchronous-search        opensearch-notifications
opensearch-cross-cluster-replication  opensearch-notifications-core
opensearch-custom-codecs              opensearch-observability
opensearch-geospatial                 opensearch-performance-analyzer
opensearch-index-management           opensearch-reports-scheduler
opensearch-job-scheduler              opensearch-security
opensearch-knn                        opensearch-security-analytics
```
Is the module intended to be this minimal? there's a bunch of things you can't do w/o plugins, most basic one being tls.

if this is not intended, i would like to start a conversation on how to best fix the situation. after linking the plugins, the security plugin crashes the unit expecting certs. I suggest just disabling the security plugin by default, since more than likely, people aren't relying on a plugin that's not available. the downside is that now the plugin needs to be explicitly enabled.. perhaps that can be remedied with an assertion or something? please let me know what you guys think. :)

## Description of changes
symlinks plugins from `opensearch` package, and disables security plugin by default.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/265193
base-commit: bf744fe90419885eefced41b3e5ae442d732712d
