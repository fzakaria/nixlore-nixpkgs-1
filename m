From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] guile-cairo: migrate to by-name
Date: Fri, 04 Oct 2024 12:36:16 +0000
Message-ID: <346423.patch.e89b77ef6c28@nixpkgs.nixlore.dev>
In-Reply-To: <346423@nixpkgs.nixlore.dev>
References: <346423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346423/commits/e89b77ef6c283e6274d92b2374fe03fe2d33cd32
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-cairo/package.nix       | 50 +++++++++++++++++++
 .../guile-modules/guile-cairo/default.nix     | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/gu/guile-cairo/package.nix
 delete mode 100644 pkgs/development/guile-modules/guile-cairo/default.nix

diff --git a/pkgs/by-name/gu/guile-cairo/package.nix b/pkgs/by-name/gu/guile-cairo/package.nix
new file mode 100644
index 000000000000..3ed308de46b1
--- /dev/null
+++ b/pkgs/by-name/gu/guile-cairo/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenv
+, fetchurl
+, cairo
+, expat
+, guile
+, guile-lib
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-cairo";
+  version = "1.11.2";
+
+  src = fetchurl {
+    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
+    hash = "sha256-YjLU3Cxb2dMxE5s7AfQ0PD4fucp4mDYaaZIGcwlBoHs=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    cairo
+    expat
+    guile
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = false; # Cannot find unit-test module from guile-lib
+  nativeCheckInputs = [ guile-lib ];
+
+  meta = with lib; {
+    homepage = "https://www.nongnu.org/guile-cairo/";
+    description = "Cairo bindings for GNU Guile";
+    longDescription = ''
+      Guile-Cairo wraps the Cairo graphics library for Guile Scheme.
+
+      Guile-Cairo is complete, wrapping almost all of the Cairo API.  It is API
+      stable, providing a firm base on which to do graphics work.  Finally, and
+      importantly, it is pleasant to use.  You get a powerful and well
+      maintained graphics library with all of the benefits of Scheme: memory
+      management, exceptions, macros, and a dynamic programming environment.
+    '';
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ vyp ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/development/guile-modules/guile-cairo/default.nix b/pkgs/development/guile-modules/guile-cairo/default.nix
deleted file mode 100644
index 3ed308de46b1..000000000000
--- a/pkgs/development/guile-modules/guile-cairo/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, cairo
-, expat
-, guile
-, guile-lib
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-cairo";
-  version = "1.11.2";
-
-  src = fetchurl {
-    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-YjLU3Cxb2dMxE5s7AfQ0PD4fucp4mDYaaZIGcwlBoHs=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-  buildInputs = [
-    cairo
-    expat
-    guile
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = false; # Cannot find unit-test module from guile-lib
-  nativeCheckInputs = [ guile-lib ];
-
-  meta = with lib; {
-    homepage = "https://www.nongnu.org/guile-cairo/";
-    description = "Cairo bindings for GNU Guile";
-    longDescription = ''
-      Guile-Cairo wraps the Cairo graphics library for Guile Scheme.
-
-      Guile-Cairo is complete, wrapping almost all of the Cairo API.  It is API
-      stable, providing a firm base on which to do graphics work.  Finally, and
-      importantly, it is pleasant to use.  You get a powerful and well
-      maintained graphics library with all of the benefits of Scheme: memory
-      management, exceptions, macros, and a dynamic programming environment.
-    '';
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ vyp ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1baa48fb72c3..3f4a1c9de583 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16773,8 +16773,6 @@ with pkgs;
 
   guile = guile_3_0;
 
-  guile-cairo = callPackage ../development/guile-modules/guile-cairo { };
-
   guile-commonmark = callPackage ../development/guile-modules/guile-commonmark { };
 
   guile-config = callPackage ../development/guile-modules/guile-config { };
