From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insert-dylib: rename from darwin.insert_dylib
Date: Thu, 04 Apr 2024 02:12:44 +0000
Message-ID: <301414.patch.37251fba479b@nixpkgs.nixlore.dev>
In-Reply-To: <301414@nixpkgs.nixlore.dev>
References: <301414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301414/commits/37251fba479b127cf17621b75f0ef410e9c45d2a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/insert-dylib/package.nix      | 43 +++++++++++++++++++
 .../darwin/insert_dylib/default.nix           | 43 -------------------
 pkgs/top-level/darwin-aliases.nix             |  4 ++
 pkgs/top-level/darwin-packages.nix            |  2 -
 4 files changed, 47 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/in/insert-dylib/package.nix
 delete mode 100644 pkgs/os-specific/darwin/insert_dylib/default.nix

diff --git a/pkgs/by-name/in/insert-dylib/package.nix b/pkgs/by-name/in/insert-dylib/package.nix
new file mode 100644
index 000000000000..f3ea2c9a09eb
--- /dev/null
+++ b/pkgs/by-name/in/insert-dylib/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "insert-dylib";
+  version = "0-unstable-2016-08-28";
+
+  src = fetchFromGitHub {
+    owner = "Tyilo";
+    repo = "insert_dylib";
+    rev = "c8beef66a08688c2feeee2c9b6eaf1061c2e67a9";
+    hash = "sha256-yq+NRU+3uBY0A7tRkK2RFKVb0+XtWy6cTH7va4BH4ys=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p Products/Release
+    $CC -o Products/Release/insert_dylib insert_dylib/main.c
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 Products/Release/insert_dylib -t $out/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Command line utility for inserting a dylib load command into a Mach-O binary";
+    homepage = "https://github.com/tyilo/insert_dylib";
+    license = lib.licenses.unfree; # no license specified
+    mainProgram = "insert_dylib";
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = lib.platforms.darwin;
+  };
+}
diff --git a/pkgs/os-specific/darwin/insert_dylib/default.nix b/pkgs/os-specific/darwin/insert_dylib/default.nix
deleted file mode 100644
index f3ea2c9a09eb..000000000000
--- a/pkgs/os-specific/darwin/insert_dylib/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "insert-dylib";
-  version = "0-unstable-2016-08-28";
-
-  src = fetchFromGitHub {
-    owner = "Tyilo";
-    repo = "insert_dylib";
-    rev = "c8beef66a08688c2feeee2c9b6eaf1061c2e67a9";
-    hash = "sha256-yq+NRU+3uBY0A7tRkK2RFKVb0+XtWy6cTH7va4BH4ys=";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-
-    mkdir -p Products/Release
-    $CC -o Products/Release/insert_dylib insert_dylib/main.c
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 Products/Release/insert_dylib -t $out/bin
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Command line utility for inserting a dylib load command into a Mach-O binary";
-    homepage = "https://github.com/tyilo/insert_dylib";
-    license = lib.licenses.unfree; # no license specified
-    mainProgram = "insert_dylib";
-    maintainers = with lib.maintainers; [ wegank ];
-    platforms = lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index 2466cae23ed8..d43f0502064e 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -50,4 +50,8 @@ mapAliases ({
   ### B ###
 
   builder = throw "'darwin.builder' has been changed and renamed to 'darwin.linux-builder'. The default ssh port is now 31022. Please update your configuration or override the port back to 22. See https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder"; # added 2023-07-06
+
+  ### I ###
+
+  insert_dylib = throw "'darwin.insert_dylib' has been renamed to 'insert-dylib'"; # added 2024-04-04
 })
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index ca2fcf140713..eef19ac6ef72 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -155,8 +155,6 @@ impure-cmds // appleSourcePackages // chooseLibs // {
     propagatedBuildInputs = [ self.signingUtils ];
   } ../os-specific/darwin/signing-utils/auto-sign-hook.sh;
 
-  insert_dylib = callPackage ../os-specific/darwin/insert_dylib { };
-
   iosSdkPkgs = callPackage ../os-specific/darwin/xcode/sdk-pkgs.nix {
     buildIosSdk = buildPackages.darwin.iosSdkPkgs.sdk;
     targetIosSdkPkgs = targetPackages.darwin.iosSdkPkgs;
