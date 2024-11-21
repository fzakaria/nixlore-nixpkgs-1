From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] xxx-pe: move to by-name
Date: Thu, 21 Nov 2024 08:48:32 +0000
Message-ID: <357828.patch.b97f7beed1b2@nixpkgs.nixlore.dev>
In-Reply-To: <357828@nixpkgs.nixlore.dev>
References: <357828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357828/commits/b97f7beed1b260dd523bb22fcf410b5500418044
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/xxe-pe/default.nix | 77 --------------------
 pkgs/by-name/xx/xxe-pe/package.nix           | 77 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 77 insertions(+), 79 deletions(-)
 delete mode 100644 pkgs/applications/editors/xxe-pe/default.nix
 create mode 100644 pkgs/by-name/xx/xxe-pe/package.nix

diff --git a/pkgs/applications/editors/xxe-pe/default.nix b/pkgs/applications/editors/xxe-pe/default.nix
deleted file mode 100644
index 6df56b9773bd..000000000000
--- a/pkgs/applications/editors/xxe-pe/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ stdenv
-, fetchurl
-, lib
-, unzip
-, makeWrapper
-, openjdk11
-, makeDesktopItem
-, icoutils
-, config
-, acceptLicense ? config.xxe-pe.acceptLicense or false
-}:
-
-let
-  pkg_path = "$out/lib/xxe";
-
-  desktopItem = makeDesktopItem {
-    name = "XMLmind XML Editor Personal Edition";
-    exec = "xxe";
-    icon = "xxe";
-    desktopName = "xxe";
-    genericName = "XML Editor";
-    categories = [ "Development" "IDE" "TextEditor" "Java" ];
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "xxe-pe";
-  version = "10.2.0";
-
-  src =
-    assert !acceptLicense -> throw ''
-      You must accept the XMLmind XML Editor Personal Edition License at
-      https://www.xmlmind.com/xmleditor/license_xxe_perso.html
-      by setting nixpkgs config option `xxe-pe.acceptLicense = true;`
-      or by using `xxe-pe.override { acceptLicense = true; }` package.
-    '';
-      fetchurl {
-        url = "https://www.xmlmind.com/xmleditor/_download/xxe-perso-${builtins.replaceStrings [ "." ] [ "_" ] version}.zip";
-        sha256 = "sha256-JZ9nQwMrQL/1HKGwvXoWlnTx55ZK/UYjMJAddCtm0rw=";
-      };
-
-  nativeBuildInputs = [
-    unzip
-    makeWrapper
-    icoutils
-  ];
-
-  dontStrip = true;
-
-  installPhase = ''
-    mkdir -p "${pkg_path}"
-    mkdir -p "${pkg_path}" "$out/share/applications"
-    cp -a * "${pkg_path}"
-    ln -s ${desktopItem}/share/applications/* $out/share/applications
-
-    icotool -x "${pkg_path}/bin/icon/xxe.ico"
-    ls
-    for f in xxe_*.png; do
-      res=$(basename "$f" ".png" | cut -d"_" -f3 | cut -d"x" -f1-2)
-      mkdir -pv "$out/share/icons/hicolor/$res/apps"
-      mv "$f" "$out/share/icons/hicolor/$res/apps/xxe.png"
-    done;
-  '';
-
-  postFixup = ''
-    mkdir -p "$out/bin"
-    makeWrapper "${pkg_path}/bin/xxe" "$out/bin/xxe" \
-      --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
-  '';
-
-  meta = with lib; {
-    description = "Strictly validating, near WYSIWYG, XML editor with DocBook support";
-    homepage = "https://www.xmlmind.com/xmleditor/";
-    license = licenses.unfree;
-    maintainers = [ ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/xx/xxe-pe/package.nix b/pkgs/by-name/xx/xxe-pe/package.nix
new file mode 100644
index 000000000000..6df56b9773bd
--- /dev/null
+++ b/pkgs/by-name/xx/xxe-pe/package.nix
@@ -0,0 +1,77 @@
+{ stdenv
+, fetchurl
+, lib
+, unzip
+, makeWrapper
+, openjdk11
+, makeDesktopItem
+, icoutils
+, config
+, acceptLicense ? config.xxe-pe.acceptLicense or false
+}:
+
+let
+  pkg_path = "$out/lib/xxe";
+
+  desktopItem = makeDesktopItem {
+    name = "XMLmind XML Editor Personal Edition";
+    exec = "xxe";
+    icon = "xxe";
+    desktopName = "xxe";
+    genericName = "XML Editor";
+    categories = [ "Development" "IDE" "TextEditor" "Java" ];
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "xxe-pe";
+  version = "10.2.0";
+
+  src =
+    assert !acceptLicense -> throw ''
+      You must accept the XMLmind XML Editor Personal Edition License at
+      https://www.xmlmind.com/xmleditor/license_xxe_perso.html
+      by setting nixpkgs config option `xxe-pe.acceptLicense = true;`
+      or by using `xxe-pe.override { acceptLicense = true; }` package.
+    '';
+      fetchurl {
+        url = "https://www.xmlmind.com/xmleditor/_download/xxe-perso-${builtins.replaceStrings [ "." ] [ "_" ] version}.zip";
+        sha256 = "sha256-JZ9nQwMrQL/1HKGwvXoWlnTx55ZK/UYjMJAddCtm0rw=";
+      };
+
+  nativeBuildInputs = [
+    unzip
+    makeWrapper
+    icoutils
+  ];
+
+  dontStrip = true;
+
+  installPhase = ''
+    mkdir -p "${pkg_path}"
+    mkdir -p "${pkg_path}" "$out/share/applications"
+    cp -a * "${pkg_path}"
+    ln -s ${desktopItem}/share/applications/* $out/share/applications
+
+    icotool -x "${pkg_path}/bin/icon/xxe.ico"
+    ls
+    for f in xxe_*.png; do
+      res=$(basename "$f" ".png" | cut -d"_" -f3 | cut -d"x" -f1-2)
+      mkdir -pv "$out/share/icons/hicolor/$res/apps"
+      mv "$f" "$out/share/icons/hicolor/$res/apps/xxe.png"
+    done;
+  '';
+
+  postFixup = ''
+    mkdir -p "$out/bin"
+    makeWrapper "${pkg_path}/bin/xxe" "$out/bin/xxe" \
+      --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
+  '';
+
+  meta = with lib; {
+    description = "Strictly validating, near WYSIWYG, XML editor with DocBook support";
+    homepage = "https://www.xmlmind.com/xmleditor/";
+    license = licenses.unfree;
+    maintainers = [ ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3393a6fb79eb..f674a6288b4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8798,8 +8798,6 @@ with pkgs;
 
   xxdiff = libsForQt5.callPackage ../development/tools/misc/xxdiff { };
 
-  xxe-pe = callPackage ../applications/editors/xxe-pe { };
-
   xxdiff-tip = xxdiff;
 
   ycmd = callPackage ../by-name/yc/ycmd/package.nix {
