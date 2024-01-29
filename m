From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: welkin
Date: Mon, 29 Jan 2024 12:44:30 +0000
Message-ID: <284763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284763
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `welkin`

### Build log
```
$ cd path/to/nixpkgs-repo
$ nix build .#welkin
error: builder for '/nix/store/7xl8irw18l7h7dpaq6x1bm26ci40jhvz-welkin-r9638.drv' failed with exit code 1;
       last 3 log lines:
       > exporting http://simile.mit.edu/repository/welkin (r9638) into /nix/store/7gxbmkqddwd547cgk92d4535c903iy00-welkin-r9638
       > svn: E170013: Unable to connect to a repository at URL 'http://simile.mit.edu/repository/welkin'
       > svn: E175003: The server at 'http://simile.mit.edu/repository/welkin' does not support the HTTP/DAV protocol
       For full logs, run 'nix log /nix/store/7xl8irw18l7h7dpaq6x1bm26ci40jhvz-welkin-r9638.drv'.
error: 1 dependencies of derivation '/nix/store/0p1s9as66gq0qkmn3smv917z8v1h561f-welkin-1.1.drv' failed to build
$  nix log /nix/store/7xl8irw18l7h7dpaq6x1bm26ci40jhvz-welkin-r9638.drv
exporting http://simile.mit.edu/repository/welkin (r9638) into /nix/store/7gxbmkqddwd547cgk92d4535c903iy00-welkin-r9638
svn: E170013: Unable to connect to a repository at URL 'http://simile.mit.edu/repository/welkin'
svn: E175003: The server at 'http://simile.mit.edu/repository/welkin' does not support the HTTP/DAV protocol
```
### Additional context

I was looking for an RDF visualizer and `nix search` found `welkin`. I don't have a greater interest in the package :)

Maybe it's time to remove the package. It is very old, we have the current version 1.1. in nixpkgs since 2011 and it appears [unmaintained](http://simile.mit.edu/welkin/) (notice at the bottom).

### Notify maintainers

@raskin as maintainer, but they don't have recent activity on github. @globin touched the package last in a meaningful way, in 2016.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3, NixOS, 23.11 (Tapir), 23.11.20231202.933d7dc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(brei_no): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284763
