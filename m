From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python311Packages.openstacksdk: 3.3.0 -> 4.0.0
Date: Tue, 10 Sep 2024 15:40:31 +0000
Message-ID: <338474.c2341296578@nixpkgs.nixlore.dev>
In-Reply-To: <338474@nixpkgs.nixlore.dev>
References: <338474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338474#issuecomment-2341296578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * python311Packages.e3-core

Fails to build because of a bad patch in itself.
```
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/c66dcj38fhsg4phv9y4i4m39gh9l8kjd-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/dx91xg3s001wzgi0z09iqv18nbq7r6b3-0001-use-distro-over-ld.patch
can't find file to patch at input line 18
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|From 189681bbfb703a7026ca7bbb3b21ef554807b144 Mon Sep 17 00:00:00 2001
|From: tali auster <taliauster@gmail.com>
|Date: Wed, 15 Nov 2023 12:15:34 -0700
|Subject: [PATCH] use distro over ld
|
|The `ld` module (linux distribution) was renamed to `distro`, presumably
|so as not to subsume binutils name.
|
|---
| setup.py              | 2 +-
| src/e3/os/platform.py | 2 +-
| 2 files changed, 2 insertions(+), 2 deletions(-)
|
|diff --git a/setup.py b/setup.py
|index c32f46f..de1ada6 100644
|--- a/setup.py
|+++ b/setup.py
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
patching file src/e3/os/platform.py
Hunk #1 succeeded at 76 (offset -2 lines).
```
