From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_6, bazel_5, bazel_4: add cpp darwin bash set -e workaround
Date: Thu, 16 Nov 2023 08:07:32 +0000
Message-ID: <267670.c1813964066@nixpkgs.nixlore.dev>
In-Reply-To: <267670@nixpkgs.nixlore.dev>
References: <267670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267670#issuecomment-1813964066
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't repro the failure locally (`nix-build -A bazel_6.tests.cpp`), so I'm not sure about the fix.

Saw it on hydra, and by chance it was reproducible on my x86-64 machine (and fixed with the change)
```console
% sw_vers 
ProductName:	macOS
ProductVersion:	12.7.1
BuildVersion:	21G920

% bash --version
GNU bash, version 3.2.57(1)-release (x86_64-apple-darwin21)
Copyright (C) 2007 Free Software Foundation, Inc.

% man readlink | tail
     file(1), ls(1), lstat(2), readlink(2), stat(2), printf(3), strftime(3)

HISTORY
     The stat utility appeared in NetBSD 1.6 and FreeBSD 4.10.

AUTHORS
     The stat utility was written by Andrew Brown <atatat@NetBSD.org>.  This man
     page was written by Jan Schaumann <jschauma@NetBSD.org>.

macOS 12.7                        June 22, 2017                       macOS 12.7
```
It also started to appear on hydra without any obvious related changes to bazel build expressions, but may potentially be related to recent upgrades like
```
12.7.1 (21G920)
(October 25, 2023) 
```
Though agree that it would be even better with more detailed investigation. It should still be reproducible for me, so can run extra tests if you have any suggestions for those
