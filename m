From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ntk (and by dependency, sorcer)
Date: Tue, 09 Jul 2024 21:54:12 +0000
Message-ID: <325948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325948
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build sorcer

### Build log
```
error: builder for '/nix/store/g7hp034qx5s6wjz4xima7f6wcf7qzlr5-ntk-1.3.1001.drv' failed with exit code 1;
       last 10 log lines:
       >     from waflib import Scripting
       >   File "/build/source/.waf3-2.0.18-cdcf693bc7ee4819313101f5afd42692/waflib/Scripting.py", line 7, in <module>
       >     from waflib import Utils,Configure,Logs,Options,ConfigSet,Context,Errors,Build,Node
       >   File "/build/source/.waf3-2.0.18-cdcf693bc7ee4819313101f5afd42692/waflib/Configure.py", line 6, in <module>
       >     from waflib import ConfigSet,Utils,Options,Logs,Context,Build,Errors
       >   File "/build/source/.waf3-2.0.18-cdcf693bc7ee4819313101f5afd42692/waflib/Options.py", line 6, in <module>
       >     from waflib import Logs,Utils,Context,Errors
       >   File "/build/source/.waf3-2.0.18-cdcf693bc7ee4819313101f5afd42692/waflib/Context.py", line 5, in <module>
       >     import os,re,imp,sys
       > ModuleNotFoundError: No module named 'imp'
       For full logs, run 'nix log /nix/store/g7hp034qx5s6wjz4xima7f6wcf7qzlr5-ntk-1.3.1001.drv'.
error: 1 dependencies of derivation '/nix/store/f5l316qjrli7iqyb9ln7mcvf1zliqp9l-sorcer-1.1.3.drv' failed to build
```
### Notify maintainers

@magnetophon

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325948
