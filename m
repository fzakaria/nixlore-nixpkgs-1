From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uutils-coreutils: add versionCheckHook
Date: Thu, 09 Jan 2025 10:57:45 +0000
Message-ID: <372336.patch.0f1e7eedbef4@nixpkgs.nixlore.dev>
In-Reply-To: <372336@nixpkgs.nixlore.dev>
References: <372336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372336/commits/0f1e7eedbef40957ec627e0acb72da29527cdfc1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-coreutils/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index 31bfa78779ae..302ea994e8aa 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -5,6 +5,8 @@
   rustPlatform,
   cargo,
   python3Packages,
+  versionCheckHook,
+
   prefix ? "uutils-",
   buildMulticallBinary ? true,
 }:
@@ -44,6 +46,17 @@ stdenv.mkDerivation rec {
   # too many impure/platform-dependent tests
   doCheck = false;
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram =
+    let
+      prefix' = lib.optionalString (prefix != null) prefix;
+    in
+    "${placeholder "out"}/bin/${prefix'}ls";
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
   meta = {
     description = "Cross-platform Rust rewrite of the GNU coreutils";
     longDescription = ''
