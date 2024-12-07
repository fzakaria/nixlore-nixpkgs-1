From: "Coca" <coca16622@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uiua: refactor to support multiple versions
Date: Sat, 07 Dec 2024 01:59:14 +0000
Message-ID: <362649.patch.ce852559bc1a@nixpkgs.nixlore.dev>
In-Reply-To: <362649@nixpkgs.nixlore.dev>
References: <362649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362649/commits/ce852559bc1a0d00fd4f31e22db967d34f86cf5e
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/generic.nix | 21 +++++++++++++--------
 pkgs/by-name/ui/uiua/package.nix |  7 +++++++
 pkgs/by-name/ui/uiua/update.sh   |  2 +-
 3 files changed, 21 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/ui/uiua/package.nix

diff --git a/pkgs/by-name/ui/uiua/generic.nix b/pkgs/by-name/ui/uiua/generic.nix
index 9c3de766bcff..a7bbce6712d7 100644
--- a/pkgs/by-name/ui/uiua/generic.nix
+++ b/pkgs/by-name/ui/uiua/generic.nix
@@ -1,3 +1,11 @@
+{
+  pname,
+  version,
+  hash,
+  cargoHash,
+  updateScript,
+}:
+
 {
   lib,
   stdenv,
@@ -12,25 +20,22 @@
 
   # passthru.tests.run
   runCommand,
-  uiua,
+  pkgs,
 }:
 
 let
   inherit (darwin.apple_sdk.frameworks) AppKit AudioUnit CoreServices;
 in
 rustPlatform.buildRustPackage rec {
-  pname = "uiua";
-  version = "0.13.0";
+  inherit pname version cargoHash;
 
   src = fetchFromGitHub {
     owner = "uiua-lang";
     repo = "uiua";
     rev = version;
-    hash = "sha256-5IqJ/lvozXzc7LRUzxpG04M3Nir+3h+GoL7dqTgC9J8=";
+    inherit hash;
   };
 
-  cargoHash = "sha256-0hbE2ZH7daw/VQLe51CxOIborABDF0x00kTyx9NCs9g=";
-
   nativeBuildInputs =
     lib.optionals (webcamSupport || stdenv.hostPlatform.isDarwin) [ rustPlatform.bindgenHook ]
     ++ lib.optionals audioSupport [ pkg-config ];
@@ -45,8 +50,8 @@ rustPlatform.buildRustPackage rec {
 
   buildFeatures = lib.optional audioSupport "audio" ++ lib.optional webcamSupport "webcam";
 
-  passthru.updateScript = ./update.sh;
-  passthru.tests.run = runCommand "uiua-test-run" { nativeBuildInputs = [ uiua ]; } ''
+  passthru.updateScript = updateScript;
+  passthru.tests.run = runCommand "uiua-test-run" { nativeBuildInputs = [ pkgs.${pname} ]; } ''
     uiua init
     diff -U3 --color=auto <(uiua run main.ua) <(echo '"Hello, World!"')
     touch $out
diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
new file mode 100644
index 000000000000..3f874b096353
--- /dev/null
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -0,0 +1,7 @@
+import ./generic.nix {
+  pname = "uiua";
+  version = "0.13.0";
+  hash = "sha256-5IqJ/lvozXzc7LRUzxpG04M3Nir+3h+GoL7dqTgC9J8=";
+  cargoHash = "sha256-0hbE2ZH7daw/VQLe51CxOIborABDF0x00kTyx9NCs9g=";
+  updateScript = ./update.sh;
+}
diff --git a/pkgs/by-name/ui/uiua/update.sh b/pkgs/by-name/ui/uiua/update.sh
index 389ba4867198..c9f8cdef5ab0 100755
--- a/pkgs/by-name/ui/uiua/update.sh
+++ b/pkgs/by-name/ui/uiua/update.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl jq nix-update common-updater-scripts
 
-nix-update uiua
+nix-update --override-filename pkgs/by-name/ui/uiua/package.nix --version-regex '^(\d*\.\d*\.\d*)$' uiua
 
 EXT_VER=$(curl https://raw.githubusercontent.com/uiua-lang/uiua-vscode/main/package.json | jq -r .version)
 update-source-version vscode-extensions.uiua-lang.uiua-vscode $EXT_VER
