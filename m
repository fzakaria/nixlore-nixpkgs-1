From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] Undo python fixes and move them to separate branch.
Date: Thu, 12 Dec 2024 08:39:34 +0000
Message-ID: <364509.patch.ce59d4dc46b4@nixpkgs.nixlore.dev>
In-Reply-To: <364509@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509/commits/ce59d4dc46b4ec46cd3e79c7997166b7a223a93e
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/default.nix           | 7 -------
 pkgs/build-support/rust/hooks/maturin-build-hook.sh | 1 -
 pkgs/by-name/ma/maturin/package.nix                 | 3 +--
 pkgs/development/python-modules/rpds-py/default.nix | 2 --
 4 files changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index fd0455796b30..2997f0f15ff6 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -9,17 +9,12 @@
 , rust
 , rustc
 , stdenv
-, python3
 
 # This confusingly-named parameter indicates the *subdirectory of
 # `target/` from which to copy the build artifacts.  It is derived
 # from a stdenv platform (or a JSON file).
 , target ? stdenv.hostPlatform.rust.cargoShortTarget
 }:
-let
- inherit (python3) pythonOnBuildForHost;
- pythonInterpreter = pythonOnBuildForHost.interpreter;
-in
 {
   cargoBuildHook = callPackage ({ }:
     makeSetupHook {
@@ -80,7 +75,6 @@ in
       };
     } ./cargo-setup-hook.sh) {};
 
-
   maturinBuildHook = callPackage ({ pkgsHostTarget }:
     makeSetupHook {
       name = "maturin-build-hook.sh";
@@ -91,7 +85,6 @@ in
       ];
       substitutions = {
         inherit (rust.envVars) rustTargetPlatformSpec setEnv;
-        pythonInterpreter = builtins.elemAt (builtins.match "([0-9]+\.[0-9]+)\.*" python3.version) 0;
       };
     } ./maturin-build-hook.sh) {};
 
diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 172104ee857a..2eab2124e70b 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -14,7 +14,6 @@ maturinBuildHook() {
 
     local flagsArray=(
         "--jobs=$NIX_BUILD_CORES"
-        "--interpreter=@pythonInterpreter@"
         "--offline"
         "--target" "@rustTargetPlatformSpec@"
         "--manylinux" "off"
diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 43512ea1b91e..482861c75067 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -24,8 +24,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-yLKt/Xml7ig6QG3T5Qn39tW7U5NIN1hSOaLiSRMiy5I=";
 
-
-  buildInputs = [python3] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.Security
     libiconv
   ];
diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
index c5272d45004e..3b6747759867 100644
--- a/pkgs/development/python-modules/rpds-py/default.nix
+++ b/pkgs/development/python-modules/rpds-py/default.nix
@@ -9,7 +9,6 @@
   rustc,
   rustPlatform,
   libiconv,
-  python3
 }:
 
 buildPythonPackage rec {
@@ -36,7 +35,6 @@ buildPythonPackage rec {
     rustPlatform.maturinBuildHook
     cargo
     rustc
-    python3
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
