From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fastjar: migrate to by-name
Date: Thu, 15 Aug 2024 01:53:41 +0000
Message-ID: <334748.patch.64dc362f8281@nixpkgs.nixlore.dev>
In-Reply-To: <334748@nixpkgs.nixlore.dev>
References: <334748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334748/commits/64dc362f8281bfaa75a00104588bb4c8f7fffaa6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastjar/package.nix           | 31 +++++++++++++++++++
 .../tools/java/fastjar/default.nix            | 31 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/fa/fastjar/package.nix
 delete mode 100644 pkgs/development/tools/java/fastjar/default.nix

diff --git a/pkgs/by-name/fa/fastjar/package.nix b/pkgs/by-name/fa/fastjar/package.nix
new file mode 100644
index 000000000000..c81df42edb11
--- /dev/null
+++ b/pkgs/by-name/fa/fastjar/package.nix
@@ -0,0 +1,31 @@
+{ fetchurl, lib, stdenv, zlib }:
+
+stdenv.mkDerivation rec {
+  pname = "fastjar";
+  version = "0.98";
+
+  src = fetchurl {
+    url = "https://download.savannah.gnu.org/releases/fastjar/fastjar-${version}.tar.gz";
+    sha256 = "0iginbz2m15hcsa3x4y7v3mhk54gr1r7m3ghx0pg4n46vv2snmpi";
+  };
+
+  buildInputs = [ zlib ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Fast Java archiver written in C";
+
+    longDescription = ''
+      Fastjar is a version of Sun's `jar' utility, written entirely in C, and
+      therefore quite a bit faster.  Fastjar can be up to 100x faster than
+      the stock `jar' program running without a JIT.
+    '';
+
+    homepage = "https://savannah.nongnu.org/projects/fastjar/";
+
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/tools/java/fastjar/default.nix b/pkgs/development/tools/java/fastjar/default.nix
deleted file mode 100644
index c81df42edb11..000000000000
--- a/pkgs/development/tools/java/fastjar/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ fetchurl, lib, stdenv, zlib }:
-
-stdenv.mkDerivation rec {
-  pname = "fastjar";
-  version = "0.98";
-
-  src = fetchurl {
-    url = "https://download.savannah.gnu.org/releases/fastjar/fastjar-${version}.tar.gz";
-    sha256 = "0iginbz2m15hcsa3x4y7v3mhk54gr1r7m3ghx0pg4n46vv2snmpi";
-  };
-
-  buildInputs = [ zlib ];
-
-  doCheck = true;
-
-  meta = {
-    description = "Fast Java archiver written in C";
-
-    longDescription = ''
-      Fastjar is a version of Sun's `jar' utility, written entirely in C, and
-      therefore quite a bit faster.  Fastjar can be up to 100x faster than
-      the stock `jar' program running without a JIT.
-    '';
-
-    homepage = "https://savannah.nongnu.org/projects/fastjar/";
-
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2031b4382b9..6fc478bc4846 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24529,8 +24529,6 @@ with pkgs;
 
   commonsMath = callPackage ../development/libraries/java/commons/math { };
 
-  fastjar = callPackage ../development/tools/java/fastjar { };
-
   httpunit = callPackage ../development/libraries/java/httpunit { };
 
   javaCup = callPackage ../development/libraries/java/cup {
