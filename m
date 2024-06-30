From: "spitulax" <spitulax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spotdl
Date: Sun, 30 Jun 2024 11:41:56 +0000
Message-ID: <323570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323570
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build spotdl.

### Build log
```
error: builder for '/nix/store/szd1m8mzld3y6bz1nc9ipzpmf59i77fg-spotdl-4.2.5.drv' failed with exit code 4;
       last 10 log lines:
       > spotdl/console/entry_point.py:10: in <module>
       >     from spotdl.console.download import download
       > spotdl/console/download.py:7: in <module>
       >     from spotdl.download.downloader import Downloader
       > spotdl/download/downloader.py:44: in <module>
       >     from spotdl.utils.lrc import generate_lrc
       > spotdl/utils/lrc.py:10: in <module>
       >     from syncedlyrics.utils import is_lrc_valid, save_lrc_file
       > E   ImportError: cannot import name 'is_lrc_valid' from 'syncedlyrics.utils' (/nix/store/b004zyxjil28rlzc0ykcvk6f9sxwxzcv-python3.11-syncedlyrics-1.0.0/lib/python3.11/site-packages/syncedlyrics/utils.py)
       > /nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/szd1m8mzld3y6bz1nc9ipzpmf59i77fg-spotdl-4.2.5.drv'.
```
### Additional context

Building from `nixos-unstable` rev `b2852eb9365c6de48ffb0dc2c9562591f652242a`.

### Notify maintainers

@dotlambda (maintainer) @fabaff (recent commit)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.4-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240624.2893f56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323570
