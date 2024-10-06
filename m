From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasm-tools: 1.217.0 -> 1.218.0
Date: Sun, 06 Oct 2024 09:57:36 +0000
Message-ID: <346839.patch.34214eb3ca8a@nixpkgs.nixlore.dev>
In-Reply-To: <346839@nixpkgs.nixlore.dev>
References: <346839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346839/commits/34214eb3ca8af16a77504943138cd31c2281a0f9
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wasm-tools/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/wasm-tools/default.nix b/pkgs/tools/misc/wasm-tools/default.nix
index ebfa6875a6f6..8666c8832c31 100644
--- a/pkgs/tools/misc/wasm-tools/default.nix
+++ b/pkgs/tools/misc/wasm-tools/default.nix
@@ -5,23 +5,21 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wasm-tools";
-  version = "1.217.0";
+  version = "1.218.0";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-nxfYoR0ba0As00WbahSVFNItSlleMmITqs8eJabjD/U=";
+    hash = "sha256-hKndaf+v7pbr4uDrh146NLify5B4iHxCV2o+D8Tg7SQ=";
     fetchSubmodules = true;
   };
 
   # Disable cargo-auditable until https://github.com/rust-secure-code/cargo-auditable/issues/124 is solved.
   auditable = false;
-  cargoHash = "sha256-mBSRJYSE3HmeWhnW4nFF8uFnUJaZ6wdqsq+GnL6SZWc=";
+  cargoHash = "sha256-7l6RCly86p3A8O1hubUyFuyK4JJNMyiJlL8tPa/rPQA=";
   cargoBuildFlags = [ "--package" "wasm-tools" ];
-  cargoTestFlags = [ "--all" ] ++
-    # Due to https://github.com/bytecodealliance/wasm-tools/issues/1820
-    [ "--" "--test-threads=1" ];
+  cargoTestFlags = [ "--all" ];
 
   meta = with lib; {
     description = "Low level tooling for WebAssembly in Rust";
