From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: seafile-server
Date: Fri, 03 Jan 2025 23:24:22 +0000
Message-ID: <370748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370748
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build seafile-server

## Build log

hydra log: https://hydra.nixos.org/build/283304144/nixlog/1
Build Log
```
repo-op.c:6408:31: error: passing argument 2 of 'g_list_sort' from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 6408 |     list = g_list_sort (list, compare_commit_by_time);
      |                               ^~~~~~~~~~~~~~~~~~~~~~
      |                               |
      |                               gint (*)(const void *, const void *, void *) {aka int (*)(const void *, const void *, void *)}
In file included from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/ghash.h:36,
                 from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:52:
/nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/glist.h:143:60: note: expected 'GCompareFunc' {aka 'int (*)(const void *, const void *)'} but argument is of type 'gint (*)(const void *, const void *, void *)' {aka 'int (*)(const void *, const void *, void *)'}
  143 |                                          GCompareFunc      compare_func) G_GNUC_WARN_UNUSED_RESULT;
```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
## Notify maintainers

@greizgh  @schmittlauch  @melvyn2

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370748
