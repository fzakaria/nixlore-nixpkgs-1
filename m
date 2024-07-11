From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Build_failure:_ganv_=E2=80=94_waf_issues_with_Python_3.12=3F?=
Date: Thu, 11 Jul 2024 17:22:37 +0000
Message-ID: <326354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326354
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build ganv

### Build log

Ends with:
```
  Running phase: configurePhase
  calling 'preConfigure' function hook '_multioutConfig'
  waf configure flags: --prefix=/nix/store/ihzj06z61bigc6igrh7vcn88iz3zjhbv-ganv-unstable-2019-12-30 configure
  Traceback (most recent call last):
    File "/build/ganv-90bd022/./waf", line 5, in <module>
      from waflib import Context, Scripting
    File "/build/ganv-90bd022/waflib/Context.py", line 9, in <module>
      import os, re, imp, sys
  ModuleNotFoundError: No module named 'imp'
```
### Additional context

It seems that the `imp` module used by waf was scheduled for removal in Python3.12. I guess #320924 triggered the issue.

### Notify maintainers

- @cillianderoiste for ganv
- @AndersonTorres for waf

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.20240707.1948467`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326354
