From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procmail: always use system `strstr`
Date: Fri, 04 Apr 2025 09:31:12 +0000
Message-ID: <395971.patch.5d3b4af481f5@nixpkgs.nixlore.dev>
In-Reply-To: <395971@nixpkgs.nixlore.dev>
References: <395971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395971/commits/5d3b4af481f54a46a3939b5bb95e6c3ab352c1dd
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream procmail build system uses a small benchmark to determine
what `strstr` implementation to use: the system one or a bespoke one.

We'd like our packaging to be deterministic, so this patch (credits to
Bernhard Wiedemann of openSUSE) fixes the detection to always use the
system `strstr`.

Potentially fixes https://github.com/NixOS/nixpkgs/issues/384714
---
 pkgs/by-name/pr/procmail/package.nix        |  3 ++
 pkgs/by-name/pr/procmail/reproducible.patch | 40 +++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/pr/procmail/reproducible.patch

diff --git a/pkgs/by-name/pr/procmail/package.nix b/pkgs/by-name/pr/procmail/package.nix
index f5e2f75bbacd..47f77406421d 100644
--- a/pkgs/by-name/pr/procmail/package.nix
+++ b/pkgs/by-name/pr/procmail/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # Avoid benchmarking the build machine to determine compilation results
+    # https://build.opensuse.org/projects/server:mail/packages/procmail/files/reproducible.patch?expand=1
+    ./reproducible.patch
     # Fix clang-16 and gcc-14 build failures:
     #   https://github.com/BuGlessRB/procmail/pull/7
     (fetchpatch {
diff --git a/pkgs/by-name/pr/procmail/reproducible.patch b/pkgs/by-name/pr/procmail/reproducible.patch
new file mode 100644
index 000000000000..7098b1789fb1
--- /dev/null
+++ b/pkgs/by-name/pr/procmail/reproducible.patch
@@ -0,0 +1,40 @@
+https://bugzilla.opensuse.org/show_bug.cgi?id=1041534
+
+Avoid benchmarking the build machine
+to determine compilation results
+
+Index: procmail-3.24/src/autoconf
+===================================================================
+--- procmail-3.24.orig/src/autoconf
++++ procmail-3.24/src/autoconf
+@@ -951,6 +951,7 @@ void*realloc(),*malloc();
+ #endif
+ int main()
+ { char*p=malloc(1),*q=0;
++#if 0
+   size_t len,last,max=BLKSIZ*64;	      /* 1M on non-SMALLHEAP systems */
+   int count=0;
+   for(last=len=INITIAL;len<=max+INITIAL;len+=BLKSIZ)
+@@ -968,6 +969,7 @@ int main()
+    { puts("#define INEFFICIENTrealloc");
+      exit(1);
+    }
++#endif
+   exit(0);
+ }
+ HERE
+@@ -1248,10 +1250,9 @@ int main(argc,argv)int argc;const char*a
+ 	if(!iter)
+ 	   iter=1;
+ 	printf("\
+-/* Your system's strstr() is %.2f times %sER than my C-routine */\n",
+-	 syscnt>=iter?(double)syscnt/iter:(double)iter/syscnt,
+-	 syscnt>=iter?"SLOW":"FAST");
+-	if(syscnt>iter+iter/16)		  /* if at least 1.0625 times slower */
++/* Your system's strstr() is %sER than my C-routine */\n",
++	 "FAST");
++	if(0)		  /* always use system strstr to have reproducible binaries */
+ 	   printf("\
+ #define SLOWstrstr\t\t\t      /* using my substitute instead */\n");
+       }
+
