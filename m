From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wasm-bindgen-cli_*: fetchCargoTarball -> fetchCargoVendor
Date: Tue, 28 Jan 2025 11:26:03 +0000
Message-ID: <377534.patch.c79f97c7874c@nixpkgs.nixlore.dev>
In-Reply-To: <377534@nixpkgs.nixlore.dev>
References: <377534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377534/commits/c79f97c7874c8934be68ae34d4eac2613f9e375e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo 1.84.0 seems to have changed the output format of cargo vendor
again, once again invalidating fetchCargoTarball FOD hashes.  It's
time to fix this once and for all, switching across the board to
fetchCargoVendor, which is not dependent on cargo vendor's output
format.
---
 pkgs/by-name/wa/wasm-bindgen-cli_0_2_100/package.nix | 4 ++--
 pkgs/by-name/wa/wasm-bindgen-cli_0_2_92/package.nix  | 4 ++--
 pkgs/by-name/wa/wasm-bindgen-cli_0_2_93/package.nix  | 4 ++--
 pkgs/by-name/wa/wasm-bindgen-cli_0_2_95/package.nix  | 4 ++--
 4 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_100/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_100/package.nix
index cbcf8d30385e..0def66ce256e 100644
--- a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_100/package.nix
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_100/package.nix
@@ -11,9 +11,9 @@ buildWasmBindgenCli rec {
     hash = "sha256-3RJzK7mkYFrs7C/WkhW9Rr4LdP5ofb2FdYGz1P7Uxog=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
+  cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     inherit (src) pname version;
-    hash = "sha256-tD0OY2PounRqsRiFh8Js5nyknQ809ZcHMvCOLrvYHRE=";
+    hash = "sha256-qsO12332HSjWCVKtf1cUePWWb9IdYUmT+8OPj/XP2WE=";
   };
 }
diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_92/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_92/package.nix
index b99c6e6ac2ae..3d908a9501ff 100644
--- a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_92/package.nix
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_92/package.nix
@@ -11,9 +11,9 @@ buildWasmBindgenCli rec {
     hash = "sha256-1VwY8vQy7soKEgbki4LD+v259751kKxSxmo/gqE6yV0=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
+  cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     inherit (src) pname version;
-    hash = "sha256-aACJ+lYNEU8FFBs158G1/JG8sc6Rq080PeKCMnwdpH0=";
+    hash = "sha256-81vQkKubMWaX0M3KAwpYgMA1zUQuImFGvh5yTW+rIAs=";
   };
 }
diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_93/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_93/package.nix
index 0ae402f94d0d..a76e94595f73 100644
--- a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_93/package.nix
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_93/package.nix
@@ -11,9 +11,9 @@ buildWasmBindgenCli rec {
     hash = "sha256-DDdu5mM3gneraM85pAepBXWn3TMofarVR4NbjMdz3r0=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
+  cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     inherit (src) pname version;
-    hash = "sha256-birrg+XABBHHKJxfTKAMSlmTVYLmnmqMDfRnmG6g/YQ=";
+    hash = "sha256-s8srI+lu+DgQ+5BbaEXC4Ja/BL+K22LIl5Gd1PwNZZk=";
   };
 }
diff --git a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_95/package.nix b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_95/package.nix
index 1061677a6955..34c590a4a250 100644
--- a/pkgs/by-name/wa/wasm-bindgen-cli_0_2_95/package.nix
+++ b/pkgs/by-name/wa/wasm-bindgen-cli_0_2_95/package.nix
@@ -11,9 +11,9 @@ buildWasmBindgenCli rec {
     hash = "sha256-prMIreQeAcbJ8/g3+pMp1Wp9H5u+xLqxRxL+34hICss=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoTarball {
+  cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
     inherit (src) pname version;
-    hash = "sha256-6iMebkD7FQvixlmghGGIvpdGwFNLfnUcFke/Rg8nPK4=";
+    hash = "sha256-+h87/onAdpG0Jmeuy0Wd2djLFOAyaE52cAfxDVVcgP8=";
   };
 }
