From: "marmolak" <marmolak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm when nextcloud-occ is used
Date: Mon, 10 Jun 2024 21:51:16 +0000
Message-ID: <318913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318913
X-GitHub-Login: marmolak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Module not found warning when `nextcloud-occ` was run.
Seems like face recognization doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set:
  ```
services.nextcloud = { 
... 
   phpExtraExtensions = all: [ all.pdlib all.bz2 ];
```
2. install recognize 7.0.0 (appstore, nextcloud configuration)
3. run: `nextcloud-occ files:scan-app-data`

Result:
```
Warning: PHP Startup: Unable to load dynamic library '/nix/store/fwjzsld9njr8l50fj15dv5zmnvd7xf98-php-pdlib-1.1.0/lib/php/extensions/pdlib.so' (tried: /nix/store/fwjzsld9njr8l50fj15dv5zmnvd7xf98-php-pdlib-1.1.0/lib/php/extensions/pdlib.so (/nix/store/fwjzsld9njr8l50fj15dv5zmnvd7xf98-php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm), /nix/store/m371rkz0wiplvfdiyigys28dskgy0mq6-php-8.3.8/lib/php/extensions//nix/store/fwjzsld9njr8l50fj15dv5zmnvd7xf98-php-pdlib-1.1.0/lib/php/extensions/pdlib.so.so (/nix/store/m371rkz0wiplvfdiyigys28dskgy0mq6-php-8.3.8/lib/php/extensions//nix/store/fwjzsld9njr8l50fj15dv5zmnvd7xf98-php-pdlib-1.1.0/lib/php/extensions/pdlib.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0
Scanning AppData for files
```
and seems like face recognization doesn't work

### Expected behavior
No unknown symbol.

### Screenshots
None

### Additional context
None

### Notify maintainers

@drupol

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.05 (Uakari), 24.05.20240609.2819fff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(rhack): `"nixos-23.11"`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/giq1qbcwfx5gq0g9jf6id0b3m55a860j-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318913
