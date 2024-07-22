From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gyb: crashes on startup, complains about missing python module
Date: Mon, 22 Jul 2024 19:43:34 +0000
Message-ID: <329225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329225
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Package `gyb` crashes on execute, complaining of missing python module.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix-shell -p gyb
[nix-shell:~]$ gyb --version
Traceback (most recent call last):
  File "/nix/store/akild48w36i3k7pc6z8nj0qbp51vmzy4-gyb-1.81/bin/.gyb-wrapped", line 87, in <module>
    import google.oauth2.service_account
ModuleNotFoundError: No module named 'google.oauth2'
```
Oddly enough, trying the import in the python repl works.
```
[nix-shell:~]$ which python
/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/bin/python

[nix-shell:~]$ python
Python 3.12.4 (main, Jun  6 2024, 18:26:44) [GCC 13.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import google.oauth2.service_account
>>> google.oauth2.service_account
<module 'google.oauth2.service_account' from '/nix/store/hcryx5gig96q4f4dhx3aphyc14x6pj8z-python3.12-google-auth-2.30.0/lib/python3.12/site-packages/google/oauth2/service_account.py'>
```
### Notify maintainers

@austinbutler

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Reproduced bug on two machines:

Machine 1:
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(grace): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/fwsfyb388gd6qfws95whlp77g3wymjxy-source`
 ```
Machine 2:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-182-generic, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/eecs/dinh/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329225
