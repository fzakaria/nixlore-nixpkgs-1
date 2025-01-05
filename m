From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Nginx with Modsecurity
Date: Sun, 05 Jan 2025 17:03:47 +0000
Message-ID: <371186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371186
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `nginx` with `nginxModules.modsecurity`

## Build log

Build Log
```
checking for pread() ... found
checking for pwrite() ... found
checking for pwritev() ... found
checking for strerrordesc_np() ... found
checking for localtime_r() ... found
checking for clock_gettime(CLOCK_MONOTONIC) ... found
checking for posix_memalign() ... found
checking for memalign() ... found
checking for mmap(MAP_ANON|MAP_SHARED) ... found
...skipping...
configuring additional modules
adding module in /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp
 + ngx_rtmp_module was configured
adding module in /nix/store/6pb7j6kymf3y4xs5blp3g8mwin2j22kk-dav
 + ngx_http_dav_ext_module was configured
adding module in /nix/store/dqbgyic8gsfaksvs8c5bw8j9dkld6nj9-moreheaders
 + ngx_http_headers_more_filter_module was configured
adding module in /nix/store/573igljdk2grkyjilgblzyq9pdwwbkkw-modsecurity-nginx
checking for ModSecurity library ... not found
checking for ModSecurity library in /usr/local/modsecurity ... not found
 ./configure: error: ngx_http_modsecurity_module requires the ModSecurity library.
```
## Additional context

I can't see what the problem is because the drv is including both `libmodsecurity` and the modsecurity source. This was last working on Dec 17th (last time I updated nixpkgs and built), but the changes since then don't seem to do anything I can spot as changing things except for *maybe* https://github.com/NixOS/nixpkgs/pull/362348.

I haven't tested changing that back yet, but it's the closest change to modules I could find.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371186
