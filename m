From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gdlv: Convert to by-name
Date: Tue, 03 Sep 2024 18:37:43 +0000
Message-ID: <339313.patch.3c841d740f9a@nixpkgs.nixlore.dev>
In-Reply-To: <339313@nixpkgs.nixlore.dev>
References: <339313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339313/commits/3c841d740f9add1e89bb16d2a249cbf8c0b5a40e
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdlv/package.nix        | 46 +++++++++++++++++++++++++
 pkgs/development/tools/gdlv/default.nix | 46 -------------------------
 pkgs/top-level/all-packages.nix         |  4 +--
 3 files changed, 48 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/gd/gdlv/package.nix
 delete mode 100644 pkgs/development/tools/gdlv/default.nix

diff --git a/pkgs/by-name/gd/gdlv/package.nix b/pkgs/by-name/gd/gdlv/package.nix
new file mode 100644
index 000000000000..7fdd6c7f796b
--- /dev/null
+++ b/pkgs/by-name/gd/gdlv/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  AppKit,
+  CoreGraphics,
+  Foundation,
+  Metal,
+}:
+buildGoModule rec {
+  pname = "gdlv";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "aarzilli";
+    repo = "gdlv";
+    rev = "v${version}";
+    hash = "sha256-OPsQOFwV6jIX4ZOVwJmpTeQUr/zkfkqCr86HmPhYarI=";
+  };
+
+  preBuild =
+    lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0")
+      ''
+        export MACOSX_DEPLOYMENT_TARGET=10.15
+      '';
+
+  vendorHash = null;
+
+  subPackages = ".";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    AppKit
+    CoreGraphics
+    Foundation
+    Metal
+  ];
+
+  meta = with lib; {
+    description = "GUI frontend for Delve";
+    mainProgram = "gdlv";
+    homepage = "https://github.com/aarzilli/gdlv";
+    maintainers = with maintainers; [ mmlb ];
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/development/tools/gdlv/default.nix b/pkgs/development/tools/gdlv/default.nix
deleted file mode 100644
index ec4fa5b35255..000000000000
--- a/pkgs/development/tools/gdlv/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  Foundation,
-  CoreGraphics,
-  Metal,
-  AppKit,
-}:
-buildGoModule rec {
-  pname = "gdlv";
-  version = "1.10.0";
-
-  src = fetchFromGitHub {
-    owner = "aarzilli";
-    repo = "gdlv";
-    rev = "v${version}";
-    hash = "sha256-OPsQOFwV6jIX4ZOVwJmpTeQUr/zkfkqCr86HmPhYarI=";
-  };
-
-  preBuild =
-    lib.optionalString (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11.0")
-      ''
-        export MACOSX_DEPLOYMENT_TARGET=10.15
-      '';
-
-  vendorHash = null;
-
-  subPackages = ".";
-
-  buildInputs = lib.optionals stdenv.isDarwin [
-    Foundation
-    CoreGraphics
-    Metal
-    AppKit
-  ];
-
-  meta = with lib; {
-    description = "GUI frontend for Delve";
-    mainProgram = "gdlv";
-    homepage = "https://github.com/aarzilli/gdlv";
-    maintainers = with maintainers; [ mmlb ];
-    license = licenses.gpl3;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab46f6533c89..5b4a7636730e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26724,8 +26724,8 @@ with pkgs;
 
   ginkgo = callPackage ../development/tools/ginkgo { };
 
-  gdlv = darwin.apple_sdk_11_0.callPackage ../development/tools/gdlv {
-    inherit (darwin.apple_sdk_11_0.frameworks) Foundation CoreGraphics Metal AppKit;
+  gdlv = callPackage ../by-name/gd/gdlv/package.nix {
+    inherit (darwin.apple_sdk_11_0.frameworks) AppKit CoreGraphics Foundation Metal;
   };
 
   go-bindata = callPackage ../development/tools/go-bindata { };
