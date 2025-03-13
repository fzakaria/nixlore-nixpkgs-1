From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] sqld: 0.24.18 -> 0.24.32
Date: Thu, 13 Mar 2025 03:19:47 +0000
Message-ID: <389421.patch.ffc671a54770@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/ffc671a547708aae39421d106ed7335fb9b541e8
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqld/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sq/sqld/package.nix b/pkgs/by-name/sq/sqld/package.nix
index e46732e52268..f7934b44ebf8 100644
--- a/pkgs/by-name/sq/sqld/package.nix
+++ b/pkgs/by-name/sq/sqld/package.nix
@@ -11,17 +11,20 @@
   stdenv,
   darwin,
   cmake,
+
+  nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "sqld";
-  version = "0.24.18";
+  version = "0.24.32";
 
   src = fetchFromGitHub {
     owner = "tursodatabase";
     repo = "libsql";
-    rev = "libsql-server-v${version}";
-    hash = "sha256-/0Sk55GBjUk/FeIoq/hGVaNGB0EM8CxygAXZ+ufvWKg=";
+    tag = "libsql-server-v${version}";
+    hash = "sha256-CiTJ9jLANBrncz/O/0k2/UI/qGCTGWLZuLQdncunlX8";
   };
 
   patches = [
@@ -39,7 +42,7 @@ rustPlatform.buildRustPackage rec {
     "sqld"
   ];
 
-  cargoHash = "sha256-hjU1Sbs68qX+Vv01Lku063OT1Sp7EMVxLyUkzcriRc0=";
+  cargoHash = "sha256-4Ma/17t+EmmjiYICBLhJifQez0dnwtjhlkmoQrAIG+s";
   useFetchCargoVendor = true;
 
   nativeBuildInputs = [
@@ -57,13 +60,25 @@ rustPlatform.buildRustPackage rec {
 
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
+  # error[E0425]: cannot find function `consume_budget` in module `tokio::task`
+  env.RUSTFLAGS = "--cfg tokio_unstable";
+
   # requires a complex setup with podman for the end-to-end tests
   doCheck = false;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "LibSQL with extended capabilities like HTTP protocol, replication, and more";
     homepage = "https://github.com/tursodatabase/libsql";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dit7ya ];
+    mainProgram = "sqld";
   };
 }
