From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-init: fix maturin error when cross building
Date: Mon, 16 Dec 2024 10:49:18 +0000
Message-ID: <365571.patch.1ae1491763c1@nixpkgs.nixlore.dev>
In-Reply-To: <365571@nixpkgs.nixlore.dev>
References: <365571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365571/commits/1ae1491763c1deab3908341c6272b127c763f07c
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/hooks/default.nix           | 3 ++-
 pkgs/build-support/rust/hooks/maturin-build-hook.sh | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 37d1b6686255..3e08517331f7 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -9,13 +9,13 @@
 , rust
 , rustc
 , stdenv
+, python3
 
 # This confusingly-named parameter indicates the *subdirectory of
 # `target/` from which to copy the build artifacts.  It is derived
 # from a stdenv platform (or a JSON file).
 , target ? stdenv.hostPlatform.rust.cargoShortTarget
 }:
-
 {
   cargoBuildHook = callPackage ({ }:
     makeSetupHook {
@@ -86,6 +86,7 @@
       ];
       substitutions = {
         inherit (rust.envVars) rustTargetPlatformSpec setEnv;
+        pythonExecutable = python3.executable;
       };
     } ./maturin-build-hook.sh) {};
 
diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 2eab2124e70b..608857ed5b92 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -14,6 +14,7 @@ maturinBuildHook() {
 
     local flagsArray=(
         "--jobs=$NIX_BUILD_CORES"
+        "--interpreter=@pythonExecutable@"
         "--offline"
         "--target" "@rustTargetPlatformSpec@"
         "--manylinux" "off"
