From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: J: default profile script calls /sbin/ldconfig which causes errors in jconsole
Date: Wed, 04 Dec 2024 17:55:27 +0000
Message-ID: <361825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361825
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The J standard profile scripts try to run `/sbin/ldconfig` to find shared libraries, for instance here https://github.com/jsoftware/jsource/blob/master/jlibrary/system/main/stdlib.ijs#L148. The `jconsole` runs this, fails, and shows an error. Also, the shared libraries are not loaded. Here is an example of regular expressions not working. The functionality uses `libpcre` which is one of the shared libraries the profile script tried to find/load.
```
$ jconsole
/bin/sh: line 1: /sbin/ldconfig: No such file or directory

   'abc' rxmatch 'the match is here: abc followed by def'
|domain error: jpcre2_compile
|   lastcomp=:0 pick rc=.    jpcre2_compile(,y);(#y);flg;msg;off;<<0

```
It looks like the relevant section can be removed from the `stdlib.ijs` and the relevant libraries added to `propagatedBuildInputs`(?). This works:
```
$ LD_PRELOAD=/nix/store/g3vi60zgyjsvij7xkk6dxky1hkwh0ynd-pcre2-10.43/lib/libpcre2-8.so jconsole
/bin/sh: line 1: /sbin/ldconfig: No such file or directory
    'abc' rxmatch 'the match is here: abc followed by def'
19 3
   
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Install J
2. Launch jconsole

## Expected behavior

No errors, working regular expressions.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.05 (Uakari), 24.05.20241112.689fed1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/etc/channels/nixpkgs`

## Notify maintainers

@axelf4 @jthulhu @raskin @synthetica

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361825
