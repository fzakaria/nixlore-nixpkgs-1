From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lldap: pin wasm-bindgen-cli to 0.2.95
Date: Thu, 16 Jan 2025 00:36:45 +0000
Message-ID: <374179.patch.33950a17821d@nixpkgs.nixlore.dev>
In-Reply-To: <374179@nixpkgs.nixlore.dev>
References: <374179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374179/commits/33950a17821d1ad5b85085f763911a3c6fc178f3
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lldap/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
index a6c13ffa81f6..17d6aa009cf0 100644
--- a/pkgs/by-name/ll/lldap/package.nix
+++ b/pkgs/by-name/ll/lldap/package.nix
@@ -12,6 +12,12 @@
 
 let
 
+  wasm-bindgen-95 = wasm-bindgen-cli.override {
+    version = "0.2.95";
+    hash = "sha256-prMIreQeAcbJ8/g3+pMp1Wp9H5u+xLqxRxL+34hICss=";
+    cargoHash = "sha256-6iMebkD7FQvixlmghGGIvpdGwFNLfnUcFke/Rg8nPK4=";
+  };
+
   commonDerivationAttrs = rec {
     pname = "lldap";
     version = "0.6.1";
@@ -38,7 +44,7 @@ let
     pname = commonDerivationAttrs.pname + "-frontend";
 
     nativeBuildInputs = [
-      wasm-pack wasm-bindgen-cli binaryen which rustc rustc.llvmPackages.lld
+      wasm-pack wasm-bindgen-95 binaryen which rustc rustc.llvmPackages.lld
     ];
 
     buildPhase = ''
