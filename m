From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: inetutils
Date: Tue, 08 Jul 2025 00:15:52 +0000
Message-ID: <423347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423347
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

I just built inetutils on a build machine that uses a ZFS filesystem.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
FAIL: libls.sh
==============

IPv4 is disabled in this running system: "127.0.0.1" Name or service not known
Suppressing non-supported IPv4.
IPv6 is disabled in this running system: "::1" Name or service not known
Suppressing non-supported IPv6.
+ mktemp -d
+ LSDIR=/build/tmp.kiMcZGBFXQ
+ test -z /build/tmp.kiMcZGBFXQ
+ test '!' -d /build/tmp.kiMcZGBFXQ
+ trap clean_lsdir EXIT HUP INT QUIT TERM
+ touch /build/tmp.kiMcZGBFXQ/foo
+ sleep 1
+ touch /build/tmp.kiMcZGBFXQ/bar.sh
+ sleep 1
+ mkdir /build/tmp.kiMcZGBFXQ/baz
+ sleep 1
+ echo foo
+ ./ls -alTt /build/tmp.kiMcZGBFXQ
+ ./ls -a1 /build/tmp.kiMcZGBFXQ
+ REPLY_a1='.
..
bar.sh
baz
foo'
+ ./ls -A1 /build/tmp.kiMcZGBFXQ
+ REPLY_A1='bar.sh
baz
foo'
+ ./ls -C /build/tmp.kiMcZGBFXQ
+ REPLY_C='bar.sh baz    foo'
+ ./ls -Cf /build/tmp.kiMcZGBFXQ
+ REPLY_Cf='bar.sh baz    foo'
+ ./ls -Cr /build/tmp.kiMcZGBFXQ
+ REPLY_Cr='foo    baz    bar.sh'
+ ./ls -Ct /build/tmp.kiMcZGBFXQ
+ REPLY_Ct='foo    baz    bar.sh'
+ ./ls -x /build/tmp.kiMcZGBFXQ
+ REPLY_x='bar.sh baz    foo    '
+ ./ls -m /build/tmp.kiMcZGBFXQ
+ REPLY_m='bar.sh, baz, foo'
+ ./ls -l /build/tmp.kiMcZGBFXQ
+ REPLY_l='total 3
-rw-r--r--  1 nixbld  nixbld  0 Jul  7 20:09 bar.sh
drwxr-xr-x  2 nixbld  nixbld  2 Jul  7 20:09 baz
-rw-r--r--  1 nixbld  nixbld  4 Jul  7 20:09 foo'
+ ./ls -l /build/tmp.kiMcZGBFXQ
+ REPLY_lT='total 3
-rw-r--r--  1 nixbld  nixbld  0 Jul  7 20:09 bar.sh
drwxr-xr-x  2 nixbld  nixbld  2 Jul  7 20:09 baz
-rw-r--r--  1 nixbld  nixbld  4 Jul  7 20:09 foo'
+ ./ls -n /build/tmp.kiMcZGBFXQ
+ REPLY_n='total 3
-rw-r--r--  1 1000  100  0 Jul  7 20:09 bar.sh
drwxr-xr-x  2 1000  100  2 Jul  7 20:09 baz
-rw-r--r--  1 1000  100  4 Jul  7 20:09 foo'
+ ./ls -Ccts /build/tmp.kiMcZGBFXQ
+ REPLY_Ccts='total 3
1 foo    1 baz    1 bar.sh'
+ ./ls -Cuts /build/tmp.kiMcZGBFXQ
+ REPLY_Cuts='total 3
1 baz    1 bar.sh 1 foo'
+ errno=0
+ sort
+ echo '.
..
bar.sh
baz
foo'
+ echo 'bar.sh
baz
foo'
+ uniq -u
+ diff='.
..'
+ echo '.
..'
+ wc -l
+ test 2 -eq 2
+ echo '.
..'
+ /nix/store/8sjx2a03hq040l7q69zwd3h6z851vfi7-gnugrep-3.11/bin/grep -c -v '^[.]\{1,2\}$'
+ test 0 -eq 0
+ test 'xbar.sh baz    foo' '!=' 'xbar.sh baz    foo'
+ errno=1
+ echo 'Failed to disable sorting with "-f".'
Failed to disable sorting with "-f".
+ test 'xbar.sh baz    foo' '!=' 'xfoo    baz    bar.sh'
+ test 'xbar.sh baz    foo' '!=' 'xfoo    baz    bar.sh'
+ test 'xbar.sh baz    foo' '!=' 'xbar.sh baz    foo    '
+ test 'xbar.sh baz    foo' '!=' 'xbar.sh, baz, foo'
+ test 'xtotal 3
-rw-r--r--  1 nixbld  nixbld  0 Jul  7 20:09 bar.sh
drwxr-xr-x  2 nixbld  nixbld  2 Jul  7 20:09 baz
-rw-r--r--  1 nixbld  nixbld  4 Jul  7 20:09 foo' '!=' 'xtotal 3
-rw-r--r--  1 1000  100  0 Jul  7 20:09 bar.sh
drwxr-xr-x  2 1000  100  2 Jul  7 20:09 baz
-rw-r--r--  1 1000  100  4 Jul  7 20:09 foo'
+ test 'xtotal 3
1 foo    1 baz    1 bar.sh' '!=' 'xtotal 3
1 baz    1 bar.sh 1 foo'
+ test 1 -ne 0
+ exit 1
+ clean_lsdir
+ test -d /build/tmp.kiMcZGBFXQ
+ echo 'Cleaning up...'
Cleaning up...
+ rm -rfv /build/tmp.kiMcZGBFXQ
removed '/build/tmp.kiMcZGBFXQ/bar.sh'
removed directory '/build/tmp.kiMcZGBFXQ/baz'
removed '/build/tmp.kiMcZGBFXQ/foo'
removed directory '/build/tmp.kiMcZGBFXQ'
FAIL libls.sh (exit status: 1)
```

### Additional context

This appears to be the same issue as described in the following Debian bug, specifically the "indeterministic filesystem" behavior mentioned there:

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1108635

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.git.0261b67f0a4a`

### Notify maintainers

cc @matthewbauer 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423347
