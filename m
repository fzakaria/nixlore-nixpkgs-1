From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gcc: Fetch a patch instead of having it locally
Date: Tue, 03 Jun 2025 14:33:19 +0000
Message-ID: <413617.patch.6b1a63dd4880@nixpkgs.nixlore.dev>
In-Reply-To: <413617@nixpkgs.nixlore.dev>
References: <413617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413617/commits/6b1a63dd4880b4522d6f7d0fafced0de7b6e39e1
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unfortunately unavoidably causes a rebuild
---
 .../gcc/patches/11/gcc-issue-103910.patch     | 41 -------------------
 .../compilers/gcc/patches/default.nix         |  6 ++-
 2 files changed, 5 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/development/compilers/gcc/patches/11/gcc-issue-103910.patch

diff --git a/pkgs/development/compilers/gcc/patches/11/gcc-issue-103910.patch b/pkgs/development/compilers/gcc/patches/11/gcc-issue-103910.patch
deleted file mode 100644
index c3edd960f097..000000000000
--- a/pkgs/development/compilers/gcc/patches/11/gcc-issue-103910.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From d243f4009d8071b734df16cd70f4c5d09a373769 Mon Sep 17 00:00:00 2001
-From: Andrew Pinski <apinski@marvell.com>
-Date: Wed, 5 Jan 2022 22:00:07 +0000
-Subject: [PATCH] Fix target/103910: missing GTY on x86_mfence causing PCH
- usage to ICE
-
-With -O3 -march=opteron, a mfence builtin is added after the loop
-to say the nontemporal stores are no longer needed. This all good
-without precompiled headers as the function decl that is referneced
-by x86_mfence is referenced in another variable but with precompiled
-headers, x86_mfence is all messed up and the decl was GC'ed away.
-This fixes the problem by marking x86_mfence as GTY to save/restore
-during precompiled headers just like most other variables in
-the header file.
-
-Committed as obvious after a bootstrap/test on x86_64-linux-gnu.
-
-gcc/ChangeLog:
-
-	PR target/103910
-	* config/i386/i386.h (x86_mfence): Mark with GTY.
----
- gcc/config/i386/i386.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/gcc/config/i386/i386.h b/gcc/config/i386/i386.h
-index f027608eefa..3ac0f698ae2 100644
---- a/gcc/config/i386/i386.h
-+++ b/gcc/config/i386/i386.h
-@@ -486,7 +486,7 @@ extern unsigned char ix86_prefetch_sse;
- 
- /* Fence to use after loop using storent.  */
- 
--extern tree x86_mfence;
-+extern GTY(()) tree x86_mfence;
- #define FENCE_FOLLOWING_MOVNT x86_mfence
- 
- /* Once GDB has been enhanced to deal with functions without frame
--- 
-2.31.1
-
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index b2f1d1ba68d2..0546d275166d 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -308,7 +308,11 @@ in
 ## gcc 11.0 and older ##############################################################################
 
 # openjdk build fails without this on -march=opteron; is upstream in gcc12
-++ optionals (is11) [ ./11/gcc-issue-103910.patch ]
+++ optional is11 (fetchpatch {
+  name = "darwin-aarch64-self-host-driver.patch";
+  url = "https://github.com/gcc-mirror/gcc/commit/d243f4009d8071b734df16cd70f4c5d09a373769.patch";
+  sha256 = "sha256-H97GZs2wwzfFGiFOgds/5KaweC+luCsWX3hRFf7+Sm4=";
+})
 
 ## gcc 10.0 and older ##############################################################################
 
