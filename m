From: "BeiyanYunyi" <14120445+BeiyanYunyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sqlite3_flutter_libs: init for sqlite 3.45.1 & 3.46.0
Date: Thu, 11 Jul 2024 18:41:33 +0000
Message-ID: <326367.patch.24743f48c549@nixpkgs.nixlore.dev>
In-Reply-To: <326367@nixpkgs.nixlore.dev>
References: <326367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326367/commits/24743f48c549de8f5f94fede11a82e578e1e0287
X-GitHub-Login: BeiyanYunyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: LostAttractor <lostattractor@gmail.com>
---
 .../dart/package-source-builders/default.nix  |  1 +
 .../sqlite3_flutter_libs/archive-version.nix  |  9 ++++
 .../sqlite3_flutter_libs/default.nix          | 42 +++++++++++++++++++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/archive-version.nix
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index 89108420b549..72c6d1f50ec2 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -8,5 +8,6 @@
   olm = callPackage ./olm { };
   sqlcipher_flutter_libs = callPackage ./sqlcipher_flutter_libs { };
   sqlite3 = callPackage ./sqlite3 { };
+  sqlite3_flutter_libs = callPackage ./sqlite3_flutter_libs { };
   system_tray = callPackage ./system-tray { };
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/archive-version.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/archive-version.nix
new file mode 100644
index 000000000000..601bb6a5889f
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/archive-version.nix
@@ -0,0 +1,9 @@
+lib: version:
+
+let
+  fragments = lib.splitVersion version;
+  major = lib.head fragments;
+  minor = lib.concatMapStrings (lib.fixedWidthNumber 2) (lib.tail fragments);
+in
+
+major + minor + "00"
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
new file mode 100644
index 000000000000..0d8c1f6ebe82
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, lib, fetchzip }:
+
+{ version, src, ... }:
+
+let
+  sqlite = lib.mapAttrs (version: hash:
+    rec {
+      url = "https://sqlite.org/2024/sqlite-autoconf-${import ./archive-version.nix lib version}.tar.gz";
+      src = fetchzip {
+        inherit url hash;
+      };
+    }) {
+      "3.45.1" = "sha256-BkcEqyVyV0XmPHjgI1N9JXQeQ4wWfkC8uZrONU6kZ0w=";
+      "3.46.0" = "sha256-3qIBBPHFw2ZNxQG3vU7RTr3FXb8hu+1LnD/vC9GoKpY=";
+    };
+in stdenv.mkDerivation rec {
+  pname = "sqlite3_flutter_libs";
+  inherit version src;
+  inherit (src) passthru;
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r "$src" "$out"
+    _replace() {
+
+      # --replace-fail messes with the file if it fails (is empty afterwards) so we do this instead
+      if cat "$out/linux/CMakeLists.txt" | grep "$1" >/dev/null 2>/dev/null; then
+        substituteInPlace "$out/linux/CMakeLists.txt" --replace "$1" "file://$2"
+      else
+        return 2
+      fi
+    }
+    _replace "${sqlite."3.45.1".url}" "${sqlite."3.45.1".src}" || \
+    _replace "${sqlite."3.46.0".url}" "${sqlite."3.46.0".src}" || \
+    (echo "unknown version of sqlite3, please add to pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs" && cat linux/CMakeLists.txt | grep "https://sqlite.org.*" -o | uniq && exit 2)
+
+    runHook postInstall
+  '';
+
+  meta.sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+}
