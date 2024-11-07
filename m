From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dart.sqlite3_flutter_libs: init
Date: Thu, 07 Nov 2024 03:50:26 +0000
Message-ID: <354133.patch.eec71562456c@nixpkgs.nixlore.dev>
In-Reply-To: <354133@nixpkgs.nixlore.dev>
References: <354133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354133/commits/eec71562456c745afc980343fc32cb01f36ae1f9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  1 +
 .../sqlite3_flutter_libs/default.nix          | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index d566ab475f09..2358156842c9 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -13,6 +13,7 @@
   rhttp = callPackage ./rhttp { };
   sqlcipher_flutter_libs = callPackage ./sqlcipher_flutter_libs { };
   sqlite3 = callPackage ./sqlite3 { };
+  sqlite3_flutter_libs = callPackage ./sqlite3_flutter_libs { };
   system_tray = callPackage ./system-tray { };
   super_native_extensions = callPackage ./super_native_extensions { };
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
new file mode 100644
index 000000000000..388cd1087b5f
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/sqlite3_flutter_libs/default.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+}:
+
+{ version, src, ... }:
+
+let
+  sqlite-autoconf = fetchurl {
+    url = "https://sqlite.org/2024/sqlite-autoconf-3470000.tar.gz";
+    hash = "sha256-g+shpvamSfUG34vTqrhaCPdVbO7V29jep0PqAD/DqVc=";
+  };
+in
+stdenv.mkDerivation {
+  pname = "sqlite3_flutter_libs";
+  inherit version src;
+  inherit (src) passthru;
+
+  postPatch = ''
+    substituteInPlace linux/CMakeLists.txt \
+      --replace-warn "https://sqlite.org/2024/sqlite-autoconf-3470000.tar.gz" "file://${sqlite-autoconf}" \
+      --replace-warn "https://sqlite.org/2024/sqlite-autoconf-3460000.tar.gz" "file://${sqlite-autoconf}"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -a ./* $out/
+
+    runHook postInstall
+  '';
+}
