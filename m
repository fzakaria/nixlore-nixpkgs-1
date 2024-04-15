From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mediawiki: use the same php everywhere
Date: Mon, 15 Apr 2024 21:03:45 +0000
Message-ID: <304370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise we might end up with eg: php 8.1 and php 8.2 mixed

## Description of changes
```
php: 8.2.18 → ∅, -38784.7 KiB
php-bcmath: 8.2.18 → ∅, -48.2 KiB
php-calendar: 8.2.18 → ∅, -39.7 KiB
php-ctype: 8.2.18 → ∅, -21.9 KiB
php-curl: 8.2.18 → ∅, -140.3 KiB
php-dom: 8.2.18 → ∅, -256.2 KiB
php-exif: 8.2.18 → ∅, -98.0 KiB
php-extra-init: 8.2.18.ini → ∅
php-fileinfo: 8.2.18 → ∅, -7005.9 KiB
php-filter: 8.2.18 → ∅, -58.2 KiB
php-ftp: 8.2.18 → ∅, -77.4 KiB
php-gd: 8.2.18 → ∅, -141.5 KiB
php-gettext: 8.2.18 → ∅, -22.0 KiB
php-gmp: 8.2.18 → ∅, -92.1 KiB
php-iconv: 8.2.18 → ∅, -58.2 KiB
php-imap: 8.2.18 → ∅, -1188.8 KiB
php-intl: 8.2.18 → ∅, -692.8 KiB
php-ldap: 8.2.18 → ∅, -119.9 KiB
php-mbstring: 8.2.18 → ∅, -1270.1 KiB
php-mysqli: 8.2.18 → ∅, -203.2 KiB
php-mysqlnd: 8.2.18 → ∅, -267.9 KiB
php-opcache: 8.2.18 → ∅, -1086.0 KiB
php-openssl: 8.2.18 → ∅, -254.1 KiB
php-pcntl: 8.2.18 → ∅, -54.9 KiB
php-pdo: 8.2.18 → ∅, -149.4 KiB
php-pdo_mysql: 8.2.18 → ∅, -40.4 KiB
php-pdo_odbc: 8.2.18 → ∅, -45.0 KiB
php-pdo_pgsql: 8.2.18 → ∅, -64.6 KiB
php-pdo_sqlite: 8.2.18 → ∅, -47.1 KiB
php-pgsql: 8.2.18 → ∅, -170.0 KiB
php-posix: 8.2.18 → ∅, -55.8 KiB
php-readline: 8.2.18 → ∅, -51.4 KiB
php-session: 8.2.18 → ∅, -126.5 KiB
php-simplexml: 8.2.18 → ∅, -76.6 KiB
php-soap: 8.2.18 → ∅, -366.5 KiB
php-sockets: 8.2.18 → ∅, -128.0 KiB
php-sodium: 8.2.18 → ∅, -143.1 KiB
php-sqlite3: 8.2.18 → ∅, -90.9 KiB
php-sysvsem: 8.2.18 → ∅, -21.8 KiB
php-tokenizer: 8.2.18 → ∅, -39.8 KiB
php-with-extensions: 8.2.18 → ∅, -127.5 KiB
php-xmlreader: 8.2.18 → ∅, -58.3 KiB
php-xmlwriter: 8.2.18 → ∅, -66.8 KiB
php-zip: 8.2.18 → ∅, -118.0 KiB
php-zlib: 8.2.18 → ∅, -74.3 KiB
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/304370
base-commit: 3350a1f03333ec947df3a37bd51e6d8773dea5d4
