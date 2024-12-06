From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Fri, 06 Dec 2024 17:11:36 +0000
Message-ID: <351010.c2523767073@nixpkgs.nixlore.dev>
In-Reply-To: <351010@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#issuecomment-2523767073
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the patches are outdated (building `pkgsCross.{mingw32,mingwW64}.python3`)
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/60ma51qz0f36kjs1wxyzbmkddlvkphnn-Python-3.12.8.tar.xz
source root is Python-3.12.8
setting SOURCE_DATE_EPOCH to timestamp 1733251361 of file Python-3.12.8/pyconfig.h.in
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/s5myj3ybdn7wrsfpydj48mm24vnvw6bc-no-ldconfig.patch
patching file Lib/ctypes/util.py
Hunk #1 succeeded at 271 (offset 3 lines).
applying patch /nix/store/r112dk8w7zvdjipki58ch00m825li7fq-virtualenv-permissions.patch
patching file Lib/venv/__init__.py
Hunk #1 succeeded at 509 with fuzz 2 (offset 130 lines).
applying patch /nix/store/lpfs02z2i2hamz9f50p4bz6v0fs0600j-mimetypes.patch
patching file Lib/mimetypes.py
Hunk #1 succeeded at 46 (offset 6 lines).
applying patch /nix/store/7f26mgj9vx5izbkbfirkd4m0dyxlrkvv-platform-triplet-detection.patch
patching file configure.ac
Hunk #1 succeeded at 941 (offset 5 lines).
Hunk #2 succeeded at 1174 (offset 5 lines).
applying patch /nix/store/6ldh5mz1w8nyfp5xhfbp9hwhc093yfrk-mingw-python-patches/mingw-python3_distutils.patch
can't find file to patch at input line 4
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff -rupN --no-dereference Python-3.11.9/Lib/distutils/ccompiler.py Python-3.11.9-new/Lib/distutils/ccompiler.py
|--- Python-3.11.9/Lib/distutils/ccompiler.py	2024-04-02 10:25:04.000000000 +0200
|+++ Python-3.11.9-new/Lib/distutils/ccompiler.py	2024-08-26 10:10:38.769671701 +0200
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
3 out of 3 hunks ignored
can't find file to patch at input line 35
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff -rupN --no-dereference Python-3.11.9/Lib/distutils/command/build_ext.py Python-3.11.9-new/Lib/distutils/command/build_ext.py
|--- Python-3.11.9/Lib/distutils/command/build_ext.py	2024-04-02 10:25:04.000000000 +0200
|+++ Python-3.11.9-new/Lib/distutils/command/build_ext.py	2024-08-26 10:10:38.770671699 +0200
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
3 out of 3 hunks ignored
can't find file to patch at input line 77
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff -rupN --no-dereference Python-3.11.9/Lib/distutils/cygwinccompiler.py Python-3.11.9-new/Lib/distutils/cygwinccompiler.py
|--- Python-3.11.9/Lib/distutils/cygwinccompiler.py	2024-04-02 10:25:04.000000000 +0200
|+++ Python-3.11.9-new/Lib/distutils/cygwinccompiler.py	2024-08-26 10:10:38.770671699 +0200
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
5 out of 5 hunks ignored
can't find file to patch at input line 140
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff -rupN --no-dereference Python-3.11.9/Lib/distutils/sysconfig.py Python-3.11.9-new/Lib/distutils/sysconfig.py
|--- Python-3.11.9/Lib/distutils/sysconfig.py	2024-04-02 10:25:04.000000000 +0200
|+++ Python-3.11.9-new/Lib/distutils/sysconfig.py	2024-08-26 10:10:38.771671698 +0200
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
2 out of 2 hunks ignored
can't find file to patch at input line 163
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff -rupN --no-dereference Python-3.11.9/Lib/distutils/util.py Python-3.11.9-new/Lib/distutils/util.py
|--- Python-3.11.9/Lib/distutils/util.py	2024-04-02 10:25:04.000000000 +0200
|+++ Python-3.11.9-new/Lib/distutils/util.py	2024-08-26 10:10:38.771671698 +0200
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
1 out of 1 hunk ignored
```
