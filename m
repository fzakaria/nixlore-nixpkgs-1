From: "gebi" <gebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env upgrade replaces sqlite 3.43.2 with sqlite-20190813-git with missing sqlite3 binary
Date: Fri, 29 Dec 2023 16:44:57 +0000
Message-ID: <277571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277571
X-GitHub-Login: gebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
after installing sqlite and getting version `3.43.2` an upgrade replaces sqlite with `sqlite-20190813-git` which does not contain an `sqlite3` binary and seems to be some lisp thing (nix channel unstable)
```
# nix-env -qc
nix-2.19.2       = 2.19.2
nss-cacert-3.92  < 3.95
sqlite-3.43.2    < 20190813-git
```
```
# nix-env --upgrade sqlite
upgrading 'sqlite-3.43.2' to 'sqlite-20190813-git'
these 14 paths will be fetched (14.33 MiB download, 90.07 MiB unpacked):
  /nix/store/blzsxq21waqg26ycqgbrckmglb1x4k7m-alexandria-20230618-git
  /nix/store/da9s6kqv9xv40lmas20akrjda5l932sk-babel-20230214-git
  /nix/store/lx2p139p7nic2drmfayjy4diq5q6f47s-cffi-0.24.1
  /nix/store/3l1wsqgwbfslnlszdxv6xgyr06m216d7-iterate-release-b0f9a9c6-git
  /nix/store/ny6z0mjbsv6xjass7y02jyxcg1kw8hw9-sbcl-2.3.11
  /nix/store/2zfy1iq9alq9j1pm0qsp12aky4qnddam-source
  /nix/store/fldw3972prvmlv87f0qf69myk79kz1g4-source
  /nix/store/jwjj5licshijmw293fhfw7fafx29cfr1-source
  /nix/store/n7a9kbgcyznpsmcqawkirz7s05q4d22c-source
  /nix/store/px593zah06i8vqjxcd9pmz3jixlbzyip-source
  /nix/store/rghnpcra9npz48j3b9skhwxn56k3gs94-source
  /nix/store/m797p5r52savpgcz2kah8673mq5bqpg7-sqlite-20190813-git
  /nix/store/najfjy94y4bpsc6lrgpfli64gwwbyn4n-trivial-features-20230618-git
  /nix/store/l0bavjhh5yayzkwssnixszs8bvpcp8ml-zstd-1.5.5
copying path '/nix/store/px593zah06i8vqjxcd9pmz3jixlbzyip-source' from 'https://cache.nixos.org'...
copying path '/nix/store/n7a9kbgcyznpsmcqawkirz7s05q4d22c-source' from 'https://cache.nixos.org'...
copying path '/nix/store/rghnpcra9npz48j3b9skhwxn56k3gs94-source' from 'https://cache.nixos.org'...
copying path '/nix/store/2zfy1iq9alq9j1pm0qsp12aky4qnddam-source' from 'https://cache.nixos.org'...
copying path '/nix/store/fldw3972prvmlv87f0qf69myk79kz1g4-source' from 'https://cache.nixos.org'...
copying path '/nix/store/jwjj5licshijmw293fhfw7fafx29cfr1-source' from 'https://cache.nixos.org'...
copying path '/nix/store/l0bavjhh5yayzkwssnixszs8bvpcp8ml-zstd-1.5.5' from 'https://cache.nixos.org'...
copying path '/nix/store/ny6z0mjbsv6xjass7y02jyxcg1kw8hw9-sbcl-2.3.11' from 'https://cache.nixos.org'...
copying path '/nix/store/blzsxq21waqg26ycqgbrckmglb1x4k7m-alexandria-20230618-git' from 'https://cache.nixos.org'...
copying path '/nix/store/3l1wsqgwbfslnlszdxv6xgyr06m216d7-iterate-release-b0f9a9c6-git' from 'https://cache.nixos.org'...
copying path '/nix/store/najfjy94y4bpsc6lrgpfli64gwwbyn4n-trivial-features-20230618-git' from 'https://cache.nixos.org'...
copying path '/nix/store/da9s6kqv9xv40lmas20akrjda5l932sk-babel-20230214-git' from 'https://cache.nixos.org'...
copying path '/nix/store/lx2p139p7nic2drmfayjy4diq5q6f47s-cffi-0.24.1' from 'https://cache.nixos.org'...
copying path '/nix/store/m797p5r52savpgcz2kah8673mq5bqpg7-sqlite-20190813-git' from 'https://cache.nixos.org'...
building '/nix/store/qpqb69kcnwpcdhqjr9x7yhpqjpd37sky-user-environment.drv'...
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. ... fresh install with nix installer, linux / multiuser
2. ... `nix-env -iA sqlite`
3. ... `nix-env --upgrade sqlite`

### Expected behavior
upgrade sqlite, not replace it with different package contents ;)

### Notify maintainers

@eelcovisser
@np

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

happens on a fresh upstream nix install via nix installer on debian and also my franken-nix system (debian with installed `nix-bin`)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0-13-amd64, Debian GNU/Linux, 12 (bookworm), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277571
