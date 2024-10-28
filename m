From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glibc: remove `ulimit -n` portion of Darwin cross patch
Date: Mon, 28 Oct 2024 00:05:50 +0000
Message-ID: <351783.patch.04fe5601d1c8@nixpkgs.nixlore.dev>
In-Reply-To: <351783@nixpkgs.nixlore.dev>
References: <351783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351783/commits/04fe5601d1c83418133405779e1086ff753bd309
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is handled in the daemon’s environment.
---
 pkgs/development/libraries/glibc/darwin-cross-build.patch | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/glibc/darwin-cross-build.patch b/pkgs/development/libraries/glibc/darwin-cross-build.patch
index b746e6369a07..ceaf6614de7a 100644
--- a/pkgs/development/libraries/glibc/darwin-cross-build.patch
+++ b/pkgs/development/libraries/glibc/darwin-cross-build.patch
@@ -1,5 +1,4 @@
 enable cross-compilation of glibc on Darwin (build=Darwin, host=Linux)
-* increase ulimit for open files: macOS default of 256 is too low for glibc build system
 * use host version of ar, which is given by environment variable
 * build system uses stamp.os and stamp.oS files, which only differ in case;
   this fails on macOS, so replace .oS with .o_S
@@ -10,11 +9,9 @@ enable cross-compilation of glibc on Darwin (build=Darwin, host=Linux)
  
  all .DEFAULT:
 -	$(MAKE) -r PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
-+	ulimit -n 1024; \
 +	$(MAKE) -r AR=$$AR PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
  
  install:
-+	ulimit -n 1024; \
  	LC_ALL=C; export LC_ALL; \
  	$(MAKE) -r PARALLELMFLAGS="$(PARALLELMFLAGS)" -C $(srcdir) objdir=`pwd` $@
  
