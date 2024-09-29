From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] garble: move to by-name; nixfmt
Date: Sun, 29 Sep 2024 09:10:48 +0000
Message-ID: <345252.patch.a93d66c9d50b@nixpkgs.nixlore.dev>
In-Reply-To: <345252@nixpkgs.nixlore.dev>
References: <345252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345252/commits/a93d66c9d50b33959fac7e37b030f283efb32681
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garble/package.nix        | 36 +++++++++++++++++++++++
 pkgs/development/tools/garble/default.nix | 35 ----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 36 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ga/garble/package.nix
 delete mode 100644 pkgs/development/tools/garble/default.nix

diff --git a/pkgs/by-name/ga/garble/package.nix b/pkgs/by-name/ga/garble/package.nix
new file mode 100644
index 000000000000..c469c0e01caf
--- /dev/null
+++ b/pkgs/by-name/ga/garble/package.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  git,
+}:
+buildGoModule rec {
+  pname = "garble";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "burrowers";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-f7coWG1CS4UL8GGqwADx5CvIk2sPONPlWW+JgRhFsb8=";
+  };
+
+  vendorHash = "sha256-SOdIlu0QrQokl9j9Ff594+1K6twU1mCuECFQaVKaPV4=";
+
+  # Used for some of the tests.
+  nativeCheckInputs = [ git ];
+
+  preBuild = lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+    # The test assumex amd64 assembly
+    rm testdata/script/asm.txtar
+  '';
+
+  meta = {
+    description = "Obfuscate Go code by wrapping the Go toolchain";
+    homepage = "https://github.com/burrowers/garble/";
+    maintainers = with lib.maintainers; [ davhau ];
+    license = lib.licenses.bsd3;
+    broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/garble.x86_64-darwin
+  };
+}
diff --git a/pkgs/development/tools/garble/default.nix b/pkgs/development/tools/garble/default.nix
deleted file mode 100644
index 0735e283d6db..000000000000
--- a/pkgs/development/tools/garble/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv
-, buildGoModule
-, fetchFromGitHub
-, lib
-, git
-}:
-buildGoModule rec {
-  pname = "garble";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "burrowers";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-f7coWG1CS4UL8GGqwADx5CvIk2sPONPlWW+JgRhFsb8=";
-  };
-
-  vendorHash = "sha256-SOdIlu0QrQokl9j9Ff594+1K6twU1mCuECFQaVKaPV4=";
-
-  # Used for some of the tests.
-  nativeCheckInputs = [git];
-
-  preBuild = lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
-    # The test assumex amd64 assembly
-    rm testdata/script/asm.txtar
-  '';
-
-  meta = {
-    description = "Obfuscate Go code by wrapping the Go toolchain";
-    homepage = "https://github.com/burrowers/garble/";
-    maintainers = with lib.maintainers; [ davhau ];
-    license = lib.licenses.bsd3;
-    broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/garble.x86_64-darwin
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0f17b22d3023..fcc1a43d9076 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19450,8 +19450,6 @@ with pkgs;
 
   ganv = callPackage ../development/libraries/ganv { };
 
-  garble = callPackage ../development/tools/garble { };
-
   gcab = callPackage ../development/libraries/gcab { };
 
   gcovr = with python3Packages; toPythonApplication gcovr;
