From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdf: 0.2.0 -> 0.3.0
Date: Sun, 02 Mar 2025 18:45:58 +0000
Message-ID: <386448.patch.f7ce935c856c@nixpkgs.nixlore.dev>
In-Reply-To: <386448@nixpkgs.nixlore.dev>
References: <386448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386448/commits/f7ce935c856c0e7ad98d03f47beac7bf8b81288c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdf/package.nix | 32 +++++++++++++++++++++++---------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index 26514d2d1305..34eeb5e2b2cc 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -6,24 +6,31 @@
   cairo,
   glib,
   poppler,
+  llvmPackages,
+  clang,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage rec {
   pname = "tdf";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "itsjunetime";
     repo = "tdf";
     fetchSubmodules = true;
-    rev = "a2b728fae3c5b0addfa64e8d3e44eac6fd50f1d9";
-    hash = "sha256-0as/tKw0nKkZn+5q5PlKwK+LZK0xWXDAdiD3valVjBs=";
+    tag = "v${version}";
+    hash = "sha256-YYsMLvhkLz1DNH4fhh1WZgEZr3eoy/7Oyz9hTw0jNaY=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-krIPfi4SM4uCw7NLauudwh1tgAaB8enDWnMC5X16n48=";
 
-  nativeBuildInputs = [ pkg-config ];
+  cargoHash = "sha256-/Mr19iXVjuzzC9rIRk8nQP5jkDSMAgspNwwketO5v24=";
+
+  nativeBuildInputs = [
+    pkg-config
+    clang
+  ];
+
   buildInputs = [
     cairo
     glib
@@ -35,13 +42,20 @@ rustPlatform.buildRustPackage {
   # No tests are currently present
   doCheck = false;
 
-  # requires nightly features (feature(portable_simd))
-  RUSTC_BOOTSTRAP = true;
+  env = {
+    CFLAGS = "-Dfdopen=__fdopen";
+    # requires nightly features (feature(portable_simd))
+    RUSTC_BOOTSTRAP = 1;
+    LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
+  };
 
   meta = {
     description = "Tui-based PDF viewer";
     homepage = "https://github.com/itsjunetime/tdf";
-    license = lib.licenses.mpl20;
+    license = with lib.licenses; [
+      agpl3Only
+      mit
+    ];
     maintainers = with lib.maintainers; [
       luftmensch-luftmensch
       DieracDelta
