From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] dart.xdg_directories: init
Date: Sun, 08 Dec 2024 11:18:42 +0000
Message-ID: <363174.patch.de816bea61eb@nixpkgs.nixlore.dev>
In-Reply-To: <363174@nixpkgs.nixlore.dev>
References: <363174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363174/commits/de816bea61ebf8440e1541e77c1f543c510fd6b6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  1 +
 .../xdg_directories/default.nix               | 25 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index 2358156842c9..e462e932cca6 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -16,4 +16,5 @@
   sqlite3_flutter_libs = callPackage ./sqlite3_flutter_libs { };
   system_tray = callPackage ./system-tray { };
   super_native_extensions = callPackage ./super_native_extensions { };
+  xdg_directories = callPackage ./xdg_directories { };
 }
diff --git a/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix b/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix
new file mode 100644
index 000000000000..e439ba4c0648
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/xdg_directories/default.nix
@@ -0,0 +1,25 @@
+{
+  stdenv,
+  xdg-user-dirs,
+}:
+
+{ version, src, ... }:
+
+stdenv.mkDerivation rec {
+  pname = "xdg_directories";
+  inherit version src;
+  inherit (src) passthru;
+
+  postPatch = ''
+    substituteInPlace ./lib/xdg_directories.dart \
+      --replace-fail "'xdg-user-dir'," "'${xdg-user-dirs}/bin/xdg-user-dir',"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . $out
+
+    runHook postInstall
+  '';
+}
