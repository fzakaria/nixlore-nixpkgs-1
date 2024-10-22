From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scite: move to pkgs/by-name
Date: Tue, 22 Oct 2024 11:23:20 +0000
Message-ID: <350462.patch.196f5c8560a0@nixpkgs.nixlore.dev>
In-Reply-To: <350462@nixpkgs.nixlore.dev>
References: <350462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350462/commits/196f5c8560a084149a06ad5bbce9ba0b7c63d9e6
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/scite/default.nix | 42 ---------------------
 pkgs/by-name/sc/scite/package.nix           | 42 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/applications/editors/scite/default.nix
 create mode 100644 pkgs/by-name/sc/scite/package.nix

diff --git a/pkgs/applications/editors/scite/default.nix b/pkgs/applications/editors/scite/default.nix
deleted file mode 100644
index 9c230a2984eb..000000000000
--- a/pkgs/applications/editors/scite/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, gtk2 }:
-
-stdenv.mkDerivation {
-  pname = "scite";
-  version = "5.2.2";
-
-  src = fetchurl {
-    url = "https://www.scintilla.org/scite522.tgz";
-    sha256 = "1q46clclx8r0b8zbq2zi89sygszgqf9ra5l83r2fs0ghvjgh2cxd";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ gtk2 ];
-  sourceRoot = "scintilla/gtk";
-
-  CXXFLAGS = [
-    # GCC 13: error: 'intptr_t' does not name a type
-    "-include cstdint"
-    "-include system_error"
-  ];
-
-  buildPhase = ''
-    make
-    cd ../../lexilla/src
-    make
-    cd ../../scite/gtk
-    make prefix=$out/
-  '';
-
-  installPhase = ''
-    make install prefix=$out/
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.scintilla.org/SciTE.html";
-    description = "SCIntilla based Text Editor";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.rszibele ];
-    mainProgram = "SciTE";
-  };
-}
diff --git a/pkgs/by-name/sc/scite/package.nix b/pkgs/by-name/sc/scite/package.nix
new file mode 100644
index 000000000000..9c230a2984eb
--- /dev/null
+++ b/pkgs/by-name/sc/scite/package.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, fetchurl, pkg-config, gtk2 }:
+
+stdenv.mkDerivation {
+  pname = "scite";
+  version = "5.2.2";
+
+  src = fetchurl {
+    url = "https://www.scintilla.org/scite522.tgz";
+    sha256 = "1q46clclx8r0b8zbq2zi89sygszgqf9ra5l83r2fs0ghvjgh2cxd";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gtk2 ];
+  sourceRoot = "scintilla/gtk";
+
+  CXXFLAGS = [
+    # GCC 13: error: 'intptr_t' does not name a type
+    "-include cstdint"
+    "-include system_error"
+  ];
+
+  buildPhase = ''
+    make
+    cd ../../lexilla/src
+    make
+    cd ../../scite/gtk
+    make prefix=$out/
+  '';
+
+  installPhase = ''
+    make install prefix=$out/
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.scintilla.org/SciTE.html";
+    description = "SCIntilla based Text Editor";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.rszibele ];
+    mainProgram = "SciTE";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 982de17fe824..a70b319c462d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32239,8 +32239,6 @@ with pkgs;
 
   sc-im = callPackage ../applications/misc/sc-im { };
 
-  scite = callPackage ../applications/editors/scite { };
-
   scli = callPackage ../applications/misc/scli { };
 
   scribus_1_5 = libsForQt5.callPackage ../applications/office/scribus/default.nix { };
