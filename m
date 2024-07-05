From: "Michael Vogel" <michael.vogel@cts.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] refactor(chromium-bin) Only return darwin package
Date: Fri, 05 Jul 2024 01:09:34 +0000
Message-ID: <324701.patch.5f5e9600e882@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/5f5e9600e882b8540d4cc7edbdb7403692bde909
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows nix to handle the supported platforms
instead of throwing a string for unsupported platforms.
---
 .../browsers/chromium-bin/darwin.nix          | 41 -----------------
 .../browsers/chromium-bin/default.nix         | 45 +++++++++++++++++--
 2 files changed, 41 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/chromium-bin/darwin.nix

diff --git a/pkgs/applications/networking/browsers/chromium-bin/darwin.nix b/pkgs/applications/networking/browsers/chromium-bin/darwin.nix
deleted file mode 100644
index 113f3f3ff245..000000000000
--- a/pkgs/applications/networking/browsers/chromium-bin/darwin.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  extractDarwinApp,
-  fetchzip,
-  stdenv,
-}:
-let
-  specs = {
-    aarch64-darwin = {
-      arch = "Mac_Arm";
-      sha256 = "sha256-8FeYbXzMDoTVxeAaKe3F4SYRKDz2pirRj3BAF7gtCR8=";
-      version = "1169958";
-    };
-    x86_64-darwin = {
-      arch = "Mac";
-      sha256 = "sha256-Dje78MSnczxHIzJG7xXkTUqF/nsdSOAvpKhGU/rxoTg=";
-      version = "1171203";
-    };
-  };
-  spec = specs.${stdenv.hostPlatform.system} or (throw "Unknown platform");
-in
-extractDarwinApp rec {
-  appName = "Chromium";
-  binaryName = appName;
-  pname = "chromium-bin";
-  version = spec.version;
-  src = fetchzip {
-    url = "https://commondatastorage.googleapis.com/chromium-browser-snapshots/${spec.arch}/${spec.version}/chrome-mac.zip";
-    sha256 = spec.sha256;
-  };
-
-  wrapBinary = true;
-  packageMeta = {
-      description = "An open source web browser from Google";
-      platforms = builtins.attrNames specs;
-      license = lib.licenses.bsd3;
-      maintainers = with lib.maintainers; [
-        michaelCTS
-      ];
-  };
-}
diff --git a/pkgs/applications/networking/browsers/chromium-bin/default.nix b/pkgs/applications/networking/browsers/chromium-bin/default.nix
index af55fa02528c..a19ec07a79de 100644
--- a/pkgs/applications/networking/browsers/chromium-bin/default.nix
+++ b/pkgs/applications/networking/browsers/chromium-bin/default.nix
@@ -1,8 +1,45 @@
 {
-  callPackage,
+  lib,
+  extractDarwinApp,
+  fetchzip,
   stdenv,
 }:
-if stdenv.isDarwin
-then callPackage ./darwin.nix {}
-else throw "chromium-bin has not been packaged for linux. use chromium instead"
+let
+  specs = {
+    aarch64-darwin = {
+      arch = "Mac_Arm";
+      sha256 = "sha256-8FeYbXzMDoTVxeAaKe3F4SYRKDz2pirRj3BAF7gtCR8=";
+      version = "1169958";
+    };
+    x86_64-darwin = {
+      arch = "Mac";
+      sha256 = "sha256-Dje78MSnczxHIzJG7xXkTUqF/nsdSOAvpKhGU/rxoTg=";
+      version = "1171203";
+    };
+  };
+  spec = specs.${stdenv.hostPlatform.system} or ({
+      arch = "";
+      sha25 = "";
+      version = "";
+  });
+in
+extractDarwinApp rec {
+  appName = "Chromium";
+  binaryName = appName;
+  pname = "chromium-bin";
+  version = spec.version;
+  src = fetchzip {
+    url = "https://commondatastorage.googleapis.com/chromium-browser-snapshots/${spec.arch}/${spec.version}/chrome-mac.zip";
+    sha256 = spec.sha256;
+  };
 
+  wrapBinary = true;
+  packageMeta = {
+      description = "An open source web browser from Google";
+      platforms = builtins.attrNames specs;
+      license = lib.licenses.bsd3;
+      maintainers = with lib.maintainers; [
+        michaelCTS
+      ];
+  };
+}
