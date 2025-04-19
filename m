From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] rustup: remove unnecessary conditions for some envvars
Date: Sat, 19 Apr 2025 10:02:10 +0000
Message-ID: <400028.patch.3de1a5cf5908@nixpkgs.nixlore.dev>
In-Reply-To: <400028@nixpkgs.nixlore.dev>
References: <400028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400028/commits/3de1a5cf5908a37b3ad4af8e177b6a83c772b0ba
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/rustup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 47486900ff96..3d33a608dac3 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -142,7 +142,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     chmod +x $out/nix-support/ld-wrapper.sh
   '';
 
-  env = lib.optionalAttrs (finalAttrs.pname == "rustup") {
+  env = {
     inherit (stdenv.cc.bintools)
       expandResponseParams
       shell
