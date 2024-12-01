From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] ios-deploy: rename from darwin.ios-deploy
Date: Sun, 01 Dec 2024 18:35:30 +0000
Message-ID: <360831.patch.af1286f0e9a9@nixpkgs.nixlore.dev>
In-Reply-To: <360831@nixpkgs.nixlore.dev>
References: <360831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360831/commits/af1286f0e9a97747abf4d5b6c11a729bccd44a1f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ios-deploy/package.nix        | 62 +++++++++++++++++++
 .../os-specific/darwin/ios-deploy/default.nix | 62 -------------------
 pkgs/top-level/darwin-aliases.nix             |  1 +
 pkgs/top-level/darwin-packages.nix            |  2 -
 4 files changed, 63 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/io/ios-deploy/package.nix
 delete mode 100644 pkgs/os-specific/darwin/ios-deploy/default.nix

diff --git a/pkgs/by-name/io/ios-deploy/package.nix b/pkgs/by-name/io/ios-deploy/package.nix
new file mode 100644
index 000000000000..c405ac8e1c8b
--- /dev/null
+++ b/pkgs/by-name/io/ios-deploy/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, darwin
+, testers
+}:
+
+let
+  privateFrameworks = "/Library/Apple/System/Library/PrivateFrameworks";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ios-deploy";
+  version = "1.12.2";
+
+  src = fetchFromGitHub {
+    owner = "ios-control";
+    repo = "ios-deploy";
+    rev = finalAttrs.version;
+    hash = "sha256-TVGC+f+1ow3b93CK3PhIL70le5SZxxb2ug5OkIg8XCA=";
+  };
+
+  buildInputs = [
+    darwin.apple_sdk.frameworks.Foundation
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    awk '{ print "\""$0"\\n\""}' src/scripts/lldb.py >> src/ios-deploy/lldb.py.h
+    clang src/ios-deploy/ios-deploy.m \
+      -framework Foundation \
+      -F${privateFrameworks} -framework MobileDevice \
+      -o ios-deploy
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ios-deploy $out/bin/ios-deploy
+
+    runHook postInstall
+  '';
+
+  __impureHostDeps = [
+    privateFrameworks
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "Install and debug iPhone apps from the command line, without using Xcode";
+    homepage = "https://github.com/ios-control/ios-deploy";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "ios-deploy";
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/os-specific/darwin/ios-deploy/default.nix b/pkgs/os-specific/darwin/ios-deploy/default.nix
deleted file mode 100644
index c405ac8e1c8b..000000000000
--- a/pkgs/os-specific/darwin/ios-deploy/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, darwin
-, testers
-}:
-
-let
-  privateFrameworks = "/Library/Apple/System/Library/PrivateFrameworks";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ios-deploy";
-  version = "1.12.2";
-
-  src = fetchFromGitHub {
-    owner = "ios-control";
-    repo = "ios-deploy";
-    rev = finalAttrs.version;
-    hash = "sha256-TVGC+f+1ow3b93CK3PhIL70le5SZxxb2ug5OkIg8XCA=";
-  };
-
-  buildInputs = [
-    darwin.apple_sdk.frameworks.Foundation
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    awk '{ print "\""$0"\\n\""}' src/scripts/lldb.py >> src/ios-deploy/lldb.py.h
-    clang src/ios-deploy/ios-deploy.m \
-      -framework Foundation \
-      -F${privateFrameworks} -framework MobileDevice \
-      -o ios-deploy
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 ios-deploy $out/bin/ios-deploy
-
-    runHook postInstall
-  '';
-
-  __impureHostDeps = [
-    privateFrameworks
-  ];
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "Install and debug iPhone apps from the command line, without using Xcode";
-    homepage = "https://github.com/ios-control/ios-deploy";
-    license = lib.licenses.gpl3Plus;
-    mainProgram = "ios-deploy";
-    maintainers = with lib.maintainers; [ wegank ];
-    platforms = lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index 768e908a361c..3bd8248805d2 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -66,6 +66,7 @@ mapAliases ({
   ### I ###
 
   insert_dylib = throw "'darwin.insert_dylib' has been renamed to 'insert-dylib'"; # added 2024-04-04
+  ios-deploy = throw "'darwin.ios-deploy' has been renamed to 'ios-deploy'"; # added 2024-11-28
 
   ### L ###
 
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 9c9cb9043591..89e10d8b0ab0 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -237,8 +237,6 @@ impure-cmds // apple-source-packages // apple-source-headers // stubs // {
   # As the name says, this is broken, but I don't want to lose it since it's a direction we want to go in
   # libdispatch-broken = callPackage ../os-specific/darwin/swift-corelibs/libdispatch.nix { };
 
-  ios-deploy = callPackage ../os-specific/darwin/ios-deploy {};
-
   # See doc/packages/darwin-builder.section.md
   linux-builder = lib.makeOverridable ({ modules }:
     let
