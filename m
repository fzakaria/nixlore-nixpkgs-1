From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Revert "Undo python fixes and move them to separate branch."
Date: Thu, 12 Dec 2024 08:39:38 +0000
Message-ID: <364509.patch.a0bc3db121c8@nixpkgs.nixlore.dev>
In-Reply-To: <364509@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509/commits/a0bc3db121c83031c70971dc8ca2812c16bea683
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 391d3afb00cabf2ab992434c9d1751c430ba6a74.
---
 pkgs/build-support/rust/hooks/default.nix           | 7 +++++++
 pkgs/build-support/rust/hooks/maturin-build-hook.sh | 1 +
 pkgs/by-name/ma/maturin/package.nix                 | 3 ++-
 pkgs/development/python-modules/rpds-py/default.nix | 2 ++
 4 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 2997f0f15ff6..fd0455796b30 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -9,12 +9,17 @@
 , rust
 , rustc
 , stdenv
+, python3
 
 # This confusingly-named parameter indicates the *subdirectory of
 # `target/` from which to copy the build artifacts.  It is derived
 # from a stdenv platform (or a JSON file).
 , target ? stdenv.hostPlatform.rust.cargoShortTarget
 }:
+let
+ inherit (python3) pythonOnBuildForHost;
+ pythonInterpreter = pythonOnBuildForHost.interpreter;
+in
 {
   cargoBuildHook = callPackage ({ }:
     makeSetupHook {
@@ -75,6 +80,7 @@
       };
     } ./cargo-setup-hook.sh) {};
 
+
   maturinBuildHook = callPackage ({ pkgsHostTarget }:
     makeSetupHook {
       name = "maturin-build-hook.sh";
@@ -85,6 +91,7 @@
       ];
       substitutions = {
         inherit (rust.envVars) rustTargetPlatformSpec setEnv;
+        pythonInterpreter = builtins.elemAt (builtins.match "([0-9]+\.[0-9]+)\.*" python3.version) 0;
       };
     } ./maturin-build-hook.sh) {};
 
diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 2eab2124e70b..172104ee857a 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -14,6 +14,7 @@ maturinBuildHook() {
 
     local flagsArray=(
         "--jobs=$NIX_BUILD_CORES"
+        "--interpreter=@pythonInterpreter@"
         "--offline"
         "--target" "@rustTargetPlatformSpec@"
         "--manylinux" "off"
diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 482861c75067..43512ea1b91e 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -24,7 +24,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-yLKt/Xml7ig6QG3T5Qn39tW7U5NIN1hSOaLiSRMiy5I=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+
+  buildInputs = [python3] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.Security
     libiconv
   ];
diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
index 3b6747759867..c5272d45004e 100644
--- a/pkgs/development/python-modules/rpds-py/default.nix
+++ b/pkgs/development/python-modules/rpds-py/default.nix
@@ -9,6 +9,7 @@
   rustc,
   rustPlatform,
   libiconv,
+  python3
 }:
 
 buildPythonPackage rec {
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     rustPlatform.maturinBuildHook
     cargo
     rustc
+    python3
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
