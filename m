From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: `proton` (built from source)
Date: Fri, 30 May 2025 15:00:56 +0000
Message-ID: <409340.c2922635545@nixpkgs.nixlore.dev>
In-Reply-To: <409340@nixpkgs.nixlore.dev>
References: <409340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409340#issuecomment-2922635545
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proton build system supports `podman` for your container system. This works well under NixOS in my experience.

If you have `podman` and `gnumake` available, you just need to apply this patch
```
diff --git a/Makefile.in b/Makefile.in
index ed307e8e..a99dc7e1 100644
--- a/Makefile.in
+++ b/Makefile.in
@@ -14,7 +14,7 @@ MFLAGS += V=1 VERBOSE=1
 --verbose? := --verbose
 endif
 
-SHELL := /bin/bash
+SHELL := bash
 
 ##
 ## General/global config
diff --git a/configure.sh b/configure.sh
index 3b5f7a4a..efbed2e9 100755
--- a/configure.sh
+++ b/configure.sh
@@ -1,4 +1,4 @@
-#!/bin/bash
+#!/usr/bin/env bash
 
 set -eu
 
```
and then run
```
mkdir build
cd build
../configure.sh --enable-ccache
make
```
and it builds everything fine.

If you provided `podman` the required containers so it didn't have to fetch them, I don't see any obvious reason you couldn't package it all up if you wanted to.
