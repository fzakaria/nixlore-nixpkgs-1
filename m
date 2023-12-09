From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gosmore: move to pkgs/by-name
Date: Sat, 09 Dec 2023 16:57:22 +0000
Message-ID: <273167.patch.1fda2b028bd4@nixpkgs.nixlore.dev>
In-Reply-To: <273167@nixpkgs.nixlore.dev>
References: <273167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273167/commits/1fda2b028bd4adb03ad41e20443cb66bc09b9b85
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gosmore/default.nix    | 38 -------------------
 .../misc/gosmore/pointer_int_comparison.patch | 11 ------
 pkgs/by-name/go/gosmore/package.nix           | 38 +++++++++++++++++++
 .../go/gosmore/pointer_int_comparison.patch   | 11 ++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 49 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/misc/gosmore/default.nix
 delete mode 100644 pkgs/applications/misc/gosmore/pointer_int_comparison.patch
 create mode 100644 pkgs/by-name/go/gosmore/package.nix
 create mode 100644 pkgs/by-name/go/gosmore/pointer_int_comparison.patch

diff --git a/pkgs/applications/misc/gosmore/default.nix b/pkgs/applications/misc/gosmore/default.nix
deleted file mode 100644
index 2bc778ff9cb2..000000000000
--- a/pkgs/applications/misc/gosmore/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, libxml2, gtk2, curl, pkg-config }:
-
-stdenv.mkDerivation rec {
-  pname = "gosmore";
-  version = "unstable-2014-03-17";
-
-  src = fetchFromGitHub {
-    owner = "openstreetmap";
-    repo = "svn-archive";
-    rev = "89b1fbfbc9e9a8b5e78795fd40bdfa60550322fc";
-    sparseCheckout = [ "applications/rendering/gosmore" ];
-    hash = "sha256-MfuJVsyGWspGNAFD6Ktbbyawb4bPwUITe7WkyFs6JxI=";
-  };
-
-  sourceRoot = "${src.name}/applications/rendering/gosmore";
-
-  buildInputs = [ libxml2 gtk2 curl ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  prePatch = ''
-    sed -e '/curl.types.h/d' -i *.{c,h,hpp,cpp}
-    sed -e "24i #include <ctime>" -e "s/data/dat/g" -i jni/libgosm.cpp
-  '';
-
-  patches = [ ./pointer_int_comparison.patch ];
-  patchFlags = [ "-p1" "--binary" ]; # patch has dos style eol
-
-  meta = with lib; {
-    description = "Open Street Map viewer";
-    homepage = "https://sourceforge.net/projects/gosmore/";
-    maintainers = with maintainers; [
-      raskin
-    ];
-    platforms = platforms.linux;
-    license = licenses.bsd2;
-  };
-}
diff --git a/pkgs/applications/misc/gosmore/pointer_int_comparison.patch b/pkgs/applications/misc/gosmore/pointer_int_comparison.patch
deleted file mode 100644
index 4a715b6d8591..000000000000
--- a/pkgs/applications/misc/gosmore/pointer_int_comparison.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- blah_/jni/gosmore.cpp	1970-01-01 01:00:01.000000000 +0100
-+++ /dev/stdin	2018-03-18 00:21:08.474217132 +0100
-@@ -1273,7 +1273,7 @@
-       if (deg[i] < -180 || deg[i] > 180) break;
-       if (i == 0 && (strncasecmp (t, "lat", 3) == 0 ||
-                      strncasecmp (t, "lon", 3) == 0)) { // lat=-25.7 lon=28.2
--        for (t += 3; t != '\0' && !isalnum (*t); t++) {}
-+        for (t += 3; *t != '\0' && !isalnum (*t); t++) {}
-       }
-       if (i == 1) { // Success !
-         //printf ("%lf %lf %u\n", deg[lonFirst ? 1 : 0], deg[lonFirst ? 0 : 1],
diff --git a/pkgs/by-name/go/gosmore/package.nix b/pkgs/by-name/go/gosmore/package.nix
new file mode 100644
index 000000000000..2bc778ff9cb2
--- /dev/null
+++ b/pkgs/by-name/go/gosmore/package.nix
@@ -0,0 +1,38 @@
+{ lib, stdenv, fetchFromGitHub, libxml2, gtk2, curl, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "gosmore";
+  version = "unstable-2014-03-17";
+
+  src = fetchFromGitHub {
+    owner = "openstreetmap";
+    repo = "svn-archive";
+    rev = "89b1fbfbc9e9a8b5e78795fd40bdfa60550322fc";
+    sparseCheckout = [ "applications/rendering/gosmore" ];
+    hash = "sha256-MfuJVsyGWspGNAFD6Ktbbyawb4bPwUITe7WkyFs6JxI=";
+  };
+
+  sourceRoot = "${src.name}/applications/rendering/gosmore";
+
+  buildInputs = [ libxml2 gtk2 curl ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  prePatch = ''
+    sed -e '/curl.types.h/d' -i *.{c,h,hpp,cpp}
+    sed -e "24i #include <ctime>" -e "s/data/dat/g" -i jni/libgosm.cpp
+  '';
+
+  patches = [ ./pointer_int_comparison.patch ];
+  patchFlags = [ "-p1" "--binary" ]; # patch has dos style eol
+
+  meta = with lib; {
+    description = "Open Street Map viewer";
+    homepage = "https://sourceforge.net/projects/gosmore/";
+    maintainers = with maintainers; [
+      raskin
+    ];
+    platforms = platforms.linux;
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/by-name/go/gosmore/pointer_int_comparison.patch b/pkgs/by-name/go/gosmore/pointer_int_comparison.patch
new file mode 100644
index 000000000000..4a715b6d8591
--- /dev/null
+++ b/pkgs/by-name/go/gosmore/pointer_int_comparison.patch
@@ -0,0 +1,11 @@
+--- blah_/jni/gosmore.cpp	1970-01-01 01:00:01.000000000 +0100
++++ /dev/stdin	2018-03-18 00:21:08.474217132 +0100
+@@ -1273,7 +1273,7 @@
+       if (deg[i] < -180 || deg[i] > 180) break;
+       if (i == 0 && (strncasecmp (t, "lat", 3) == 0 ||
+                      strncasecmp (t, "lon", 3) == 0)) { // lat=-25.7 lon=28.2
+-        for (t += 3; t != '\0' && !isalnum (*t); t++) {}
++        for (t += 3; *t != '\0' && !isalnum (*t); t++) {}
+       }
+       if (i == 1) { // Success !
+         //printf ("%lf %lf %u\n", deg[lonFirst ? 1 : 0], deg[lonFirst ? 0 : 1],
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b956505cdc8..7cf4557452e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32302,8 +32302,6 @@ with pkgs;
 
   gostatic = callPackage ../applications/misc/gostatic { };
 
-  gosmore = callPackage ../applications/misc/gosmore { };
-
   gossa = callPackage ../applications/networking/gossa { };
 
   gpsbabel = libsForQt5.callPackage ../applications/misc/gpsbabel { };
