From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] gdbm: add upstream patch for Darwin build failure
Date: Thu, 24 Apr 2025 19:02:03 +0000
Message-ID: <401526.patch.f86f75312764@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/f86f75312764a491e6e9b4708e6f9cf88b9fba41
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdbm/package.nix              |  5 ++++
 .../upstream-darwin-clock-nanosleep-fix.patch | 26 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/gd/gdbm/upstream-darwin-clock-nanosleep-fix.patch

diff --git a/pkgs/by-name/gd/gdbm/package.nix b/pkgs/by-name/gd/gdbm/package.nix
index 92f9e48eaefc..902e2e13cb31 100644
--- a/pkgs/by-name/gd/gdbm/package.nix
+++ b/pkgs/by-name/gd/gdbm/package.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-0C2zxZJu2Hf4gXuBzR+S9T73TKjG21Q/u6AnGzTzk+w=";
   };
 
+  patches = [
+    # Remove on next release.
+    ./upstream-darwin-clock-nanosleep-fix.patch
+  ];
+
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
   configureFlags = [ (lib.enableFeature true "libgdbm-compat") ];
diff --git a/pkgs/by-name/gd/gdbm/upstream-darwin-clock-nanosleep-fix.patch b/pkgs/by-name/gd/gdbm/upstream-darwin-clock-nanosleep-fix.patch
new file mode 100644
index 000000000000..cbc1045305b7
--- /dev/null
+++ b/pkgs/by-name/gd/gdbm/upstream-darwin-clock-nanosleep-fix.patch
@@ -0,0 +1,26 @@
+From ed0a865345681982ea02c6159c0f3d7702c928a1 Mon Sep 17 00:00:00 2001
+From: Sergey Poznyakoff <gray@gnu.org>
+Date: Thu, 27 Mar 2025 20:29:10 +0200
+Subject: Use nanosleep instead of clock_nanosleep
+
+The latter is not available on macOS
+---
+ src/lock.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/lock.c b/src/lock.c
+index a43d9c3..cf28478 100644
+--- a/src/lock.c
++++ b/src/lock.c
+@@ -291,7 +291,7 @@ _gdbm_lockwait_retry (GDBM_FILE dbf, struct timespec const *ts,
+       if (timespec_cmp (&ttw, iv) < 0)
+ 	break;
+       timespec_sub (&ttw, iv);
+-      if (clock_nanosleep (CLOCK_REALTIME, 0, iv, &r))
++      if (nanosleep (iv, &r))
+ 	{
+ 	  if (errno == EINTR)
+ 	    timespec_add (&ttw, &r);
+-- 
+cgit v1.2.3
+
