From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gcc: Remove unnecessary patch update script
Date: Tue, 03 Jun 2025 14:33:20 +0000
Message-ID: <413617.patch.ac165bd9b70b@nixpkgs.nixlore.dev>
In-Reply-To: <413617@nixpkgs.nixlore.dev>
References: <413617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413617/commits/ac165bd9b70ba67831121ebab277c7ccc956231a
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is in recent gcc versions
---
 .../gcc/patches/update-mcfgthread-patches.sh      | 15 ---------------
 1 file changed, 15 deletions(-)
 delete mode 100755 pkgs/development/compilers/gcc/patches/update-mcfgthread-patches.sh

diff --git a/pkgs/development/compilers/gcc/patches/update-mcfgthread-patches.sh b/pkgs/development/compilers/gcc/patches/update-mcfgthread-patches.sh
deleted file mode 100755
index c4fd79b26c34..000000000000
--- a/pkgs/development/compilers/gcc/patches/update-mcfgthread-patches.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-#!/usr/bin/env nix-shell
-#! nix-shell -i bash -p curl
-
-# We use this script to download local copies instead of using
-# fetchpatch because lmhouse/MINGW-packages-dev is constantly rebased
-# against msys2/MINGW-packages-dev and won't have stable commit hashes.
-
-name=Added-mcf-thread-model-support-from-mcfgthread.patch
-source=https://raw.githubusercontent.com/lhmouse/MINGW-packages-dev/master/mingw-w64-gcc-git
-dest=$(dirname "$0")
-
-for majorVersion in 6 7 8 9 10; do
-    curl "$source/9000-gcc-$majorVersion-branch-$name" \
-         > "$dest/$majorVersion/$name"
-done
