From: "xvrqt" <git@xvrqt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-bindgen-cli: 0.2.92 -> 0.2.93
Date: Tue, 27 Aug 2024 10:03:58 +0000
Message-ID: <337677.patch.884fbccb56c3@nixpkgs.nixlore.dev>
In-Reply-To: <337677@nixpkgs.nixlore.dev>
References: <337677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337677/commits/884fbccb56c3bccdbedb3343e782cbde121ce9d2
X-GitHub-Login: xvrqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/wasm-bindgen-cli/default.nix        | 46 +++++++++++--------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/tools/wasm-bindgen-cli/default.nix b/pkgs/development/tools/wasm-bindgen-cli/default.nix
index 6fce69be410a..0acfd6bcbc85 100644
--- a/pkgs/development/tools/wasm-bindgen-cli/default.nix
+++ b/pkgs/development/tools/wasm-bindgen-cli/default.nix
@@ -1,18 +1,18 @@
-{ lib
-, rustPlatform
-, fetchCrate
-, nix-update-script
-, nodejs
-, pkg-config
-, openssl
-, stdenv
-, curl
-, Security
-, version ? "0.2.92"
-, hash ? "sha256-1VwY8vQy7soKEgbki4LD+v259751kKxSxmo/gqE6yV0="
-, cargoHash ? "sha256-aACJ+lYNEU8FFBs158G1/JG8sc6Rq080PeKCMnwdpH0="
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nix-update-script,
+  nodejs,
+  pkg-config,
+  openssl,
+  stdenv,
+  curl,
+  Security,
+  version ? "0.2.93",
+  hash ? "sha256-DDdu5mM3gneraM85pAepBXWn3TMofarVR4NbjMdz3r0=",
+  cargoHash ? "sha256-birrg+XABBHHKJxfTKAMSlmTVYLmnmqMDfRnmG6g/YQ=",
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "wasm-bindgen-cli";
   inherit version hash cargoHash;
@@ -21,22 +21,28 @@ rustPlatform.buildRustPackage rec {
     inherit pname version hash;
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [pkg-config];
 
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ curl Security ];
+  buildInputs = [openssl] ++ lib.optionals stdenv.isDarwin [curl Security];
 
-  nativeCheckInputs = [ nodejs ];
+  nativeCheckInputs = [nodejs];
 
   # tests require it to be ran in the wasm-bindgen monorepo
   doCheck = false;
 
   meta = with lib; {
     homepage = "https://rustwasm.github.io/docs/wasm-bindgen/";
-    license = with licenses; [ asl20 /* or */ mit ];
+    license = with licenses; [
+      asl20
+      /*
+      or
+      */
+      mit
+    ];
     description = "Facilitating high-level interactions between wasm modules and JavaScript";
-    maintainers = with maintainers; [ rizary ];
+    maintainers = with maintainers; [rizary];
     mainProgram = "wasm-bindgen";
   };
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {};
 }
