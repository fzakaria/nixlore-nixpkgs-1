From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pharo segfaults when is not called directly
Date: Sat, 23 Dec 2023 06:24:21 +0000
Message-ID: <276219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276219
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
suhr@zbook:~/Pharo/ > nix-shell -p pharo

[nix-shell:~/Pharo]$ pharo
Segmentation fault (образ памяти сброшен на диск)

[nix-shell:~/Pharo]$ which pharo
/nix/store/9dm6l5hj82d5i7bci4yyck475i5g67kk-pharo-10.0.8/bin/pharo

[nix-shell:~/Pharo]$ /nix/store/9dm6l5hj82d5i7bci4yyck475i5g67kk-pharo-10.0.8/bin/pharo
Usage: Pharo [<option>...] [<imageName> [<argument>...]]
       Pharo [<option>...] -- [<argument>...]

Common <option>s:
  --help                               Print this help message, then exit
  --headless                           Run in headless (no window) mode (default: true)
  --worker                             Run in worker thread (default: false)
  --logLevel=<level>                   Sets the log level number (ERROR(1), WARN(2), INFO(3), DEBUG(4), TRACE(5))
  --version                            Print version information, then exit
  --maxFramesToLog=<cant>              Sets the max numbers of Smalltalk frames to log
  --maxOldSpaceSize=<bytes>            Sets the max size of the old space. As the other
                                       spaces are fixed (or calculated from this) with
                                       this parameter is possible to set the total size.
                                       It is possible to use k(kB), M(MB) and G(GB).
  --codeSize=<size>[mk]                Sets the max size of code zone.
                                       It is possible to use k(kB), M(MB) and G(GB).
  --edenSize=<size>[mk]                Sets the size of eden
                                       It is possible to use k(kB), M(MB) and G(GB).
  --minPermSpaceSize=<size>[mk]        Sets the size of eden
                                       It is possible to use k(kB), M(MB) and G(GB).

Notes:

  <imageName> defaults to `Pharo.image'.
  <argument>s are ignored, but are processed by the Pharo image.
  Precede <arguments> by `--' to use default image.
```
### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 24.05 (Uakari), 24.05pre560622.91a00709aebb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixos"`
 - channels(suhr): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276219
