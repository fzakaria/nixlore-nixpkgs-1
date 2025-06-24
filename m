From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dart.flutter_rust_bridge: init
Date: Tue, 24 Jun 2025 04:03:32 +0000
Message-ID: <419446.patch.bbb5265a6721@nixpkgs.nixlore.dev>
In-Reply-To: <419446@nixpkgs.nixlore.dev>
References: <419446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419446/commits/bbb5265a672156d97080ef0ff685c207dd02fed2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  1 +
 .../flutter_rust_bridge/default.nix           | 26 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/flutter_rust_bridge/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index 24a0440e951b..ea9e603859b1 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -4,6 +4,7 @@
   audiotags = callPackage ./audiotags { };
   file_picker = callPackage ./file_picker { };
   flutter_discord_rpc = callPackage ./flutter_discord_rpc { };
+  flutter_rust_bridge = callPackage ./flutter_rust_bridge { };
   flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
   flutter_vodozemac = callPackage ./flutter_vodozemac { };
   flutter_volume_controller = callPackage ./flutter_volume_controller { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_rust_bridge/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter_rust_bridge/default.nix
new file mode 100644
index 000000000000..770763e758ae
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_rust_bridge/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  stdenv,
+}:
+
+{ version, src, ... }:
+
+stdenv.mkDerivation {
+  pname = "flutter_rust_bridge";
+  inherit version src;
+  inherit (src) passthru;
+
+  postPatch = lib.optionalString (lib.versionAtLeast version "2.0.0") ''
+    substituteInPlace lib/src/cli/build_web/executor.dart \
+      --replace-fail "'-Z'," "" \
+      --replace-fail "'build-std=std,panic_abort'," ""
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
