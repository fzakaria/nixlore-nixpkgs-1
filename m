From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensions.vadimcn.vscode-lldb: cleanup lldb derivation
Date: Wed, 15 Jan 2025 05:03:17 +0000
Message-ID: <373933.patch.87fe42d77fb9@nixpkgs.nixlore.dev>
In-Reply-To: <373933@nixpkgs.nixlore.dev>
References: <373933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373933/commits/87fe42d77fb9d381175b495f9993be911dbccc67
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vadimcn.vscode-lldb/default.nix           |  3 +-
 .../extensions/vadimcn.vscode-lldb/lldb.nix   | 40 +++++++++----------
 2 files changed, 21 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
index a4dec529aba6..c28093798a43 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  runCommand,
   rustPlatform,
   makeWrapper,
   llvmPackages,
@@ -33,7 +32,7 @@ let
   };
 
   # need to build a custom version of lldb and llvm for enhanced rust support
-  lldb = (import ./lldb.nix { inherit fetchFromGitHub runCommand llvmPackages; });
+  lldb = (import ./lldb.nix { inherit fetchFromGitHub llvmPackages; });
 
   adapter = rustPlatform.buildRustPackage {
     pname = "${pname}-adapter";
diff --git a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/lldb.nix b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/lldb.nix
index 7708c52c80b0..5a17141bf933 100644
--- a/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/lldb.nix
+++ b/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/lldb.nix
@@ -1,7 +1,6 @@
 # Patched lldb for Rust language support.
 {
   fetchFromGitHub,
-  runCommand,
   llvmPackages,
 }:
 let
@@ -12,24 +11,25 @@ let
     rev = "4c267c83cbb55fedf2e0b89644dc1db320fdfde7";
     hash = "sha256-jM//ej6AxnRYj+8BAn4QrxHPT6HiDzK5RqHPSg3dCcw=";
   };
-in
-(llvmPackages.lldb.overrideAttrs (oldAttrs: rec {
-  passthru = (oldAttrs.passthru or { }) // {
-    inherit llvmSrc;
-  };
 
-  doInstallCheck = true;
+  lldbDrv = llvmPackages.lldb.overrideAttrs (oldAttrs: {
+    passthru = (oldAttrs.passthru or { }) // {
+      inherit llvmSrc;
+    };
 
-  # installCheck for lldb_14 currently broken
-  # https://github.com/NixOS/nixpkgs/issues/166604#issuecomment-1086103692
-  # ignore the oldAttrs installCheck
-  installCheckPhase = ''
-    versionOutput="$($out/bin/lldb --version)"
-    echo "'lldb --version' returns: $versionOutput"
-    echo "$versionOutput" | grep -q 'rust-enabled'
-  '';
-})).override
-  ({
-    monorepoSrc = llvmSrc;
-    libllvm = llvmPackages.libllvm.override ({ monorepoSrc = llvmSrc; });
-  })
+    doInstallCheck = true;
+
+    # installCheck for lldb_14 currently broken
+    # https://github.com/NixOS/nixpkgs/issues/166604#issuecomment-1086103692
+    # ignore the oldAttrs installCheck
+    installCheckPhase = ''
+      versionOutput="$($out/bin/lldb --version)"
+      echo "'lldb --version' returns: $versionOutput"
+      echo "$versionOutput" | grep -q 'rust-enabled'
+    '';
+  });
+in
+lldbDrv.override {
+  monorepoSrc = llvmSrc;
+  libllvm = llvmPackages.libllvm.override { monorepoSrc = llvmSrc; };
+}
