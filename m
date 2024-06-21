From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] netbsd.libc: Use multiple outputs
Date: Fri, 21 Jun 2024 22:34:35 +0000
Message-ID: <321615.patch.42c46abeef5f@nixpkgs.nixlore.dev>
In-Reply-To: <321615@nixpkgs.nixlore.dev>
References: <321615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321615/commits/42c46abeef5f34b8abd9671230799cc38fc3f59c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally good practice.

(cherry picked from commit 8cc7430d51e70a8aed0df60dd1590611e9c81262)
---
 pkgs/os-specific/bsd/netbsd/pkgs/libc.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
index 8d590e5f0790..e0f9cf46bea8 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
@@ -24,6 +24,12 @@
 mkDerivation {
   noLibc = true;
   path = "lib/libc";
+  outputs = [
+    "out"
+    "dev"
+    "man"
+    "tags"
+  ];
   USE_FORT = "yes";
   MKPROFILE = "no";
   extraPaths = [
@@ -68,17 +74,17 @@ mkDerivation {
   makeFlags = defaultMakeFlags ++ [ "FILESDIR=$(out)/var/db" ];
   postInstall = ''
     pushd ${headers}
-    find . -type d -exec mkdir -p $out/\{} \;
-    find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
+    find include -type d -exec mkdir -p "$dev/{}" ';'
+    find include '(' -type f -o -type l ')' -exec cp -pr "{}" "$dev/{}" ';'
     popd
 
     pushd ${csu}
-    find . -type d -exec mkdir -p $out/\{} \;
-    find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
+    find lib -type d -exec mkdir -p "$out/{}" ';'
+    find lib '(' -type f -o -type l ')' -exec cp -pr "{}" "$out/{}" ';'
     popd
 
     NIX_CFLAGS_COMPILE+=" -B$out/lib"
-    NIX_CFLAGS_COMPILE+=" -I$out/include"
+    NIX_CFLAGS_COMPILE+=" -I$dev/include"
     NIX_LDFLAGS+=" -L$out/lib"
 
     make -C $BSDSRCDIR/lib/libpthread $makeFlags
@@ -104,6 +110,8 @@ mkDerivation {
 
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags
     make -C $BSDSRCDIR/lib/libcrypt $makeFlags install
+
+    moveToOutput var/db/libc.tags "$tags"
   '';
   postPatch = ''
     sed -i 's,/usr\(/include/sys/syscall.h\),${headers}\1,g' \
