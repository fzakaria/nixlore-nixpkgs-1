From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honk: 1.5.1 -> 1.5.2
Date: Fri, 04 Jul 2025 13:39:24 +0000
Message-ID: <422421.patch.77cfb5b4bcf7@nixpkgs.nixlore.dev>
In-Reply-To: <422421@nixpkgs.nixlore.dev>
References: <422421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422421/commits/77cfb5b4bcf7385344ca6cc2cddca30147acc0ba
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honk/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ho/honk/package.nix b/pkgs/by-name/ho/honk/package.nix
index 2d8ddf007e89..48afc4e2c7c4 100644
--- a/pkgs/by-name/ho/honk/package.nix
+++ b/pkgs/by-name/ho/honk/package.nix
@@ -6,14 +6,13 @@
   installShellFiles,
   nixosTests,
 }:
-
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "honk";
-  version = "1.5.1";
+  version = "1.5.2";
 
   src = fetchurl {
-    url = "https://humungus.tedunangst.com/r/honk/d/honk-${version}.tgz";
-    hash = "sha256-VOeA2oQNmcEVfvWrKnWWUz6n+WjMuxYQnbqPfWaHGLM=";
+    url = "https://humungus.tedunangst.com/r/honk/d/honk-${finalAttrs.version}.tgz";
+    hash = "sha256-7dIui+VMHn916yMdhqN6Pk2P/s0vvXzVKFsTZ5wp12A=";
   };
   vendorHash = null;
 
@@ -37,8 +36,8 @@ buildGoModule rec {
   '';
 
   postInstall = ''
-    mkdir -p $out/share/${pname}
-    mkdir -p $out/share/doc/${pname}
+    mkdir -p $out/share/honk
+    mkdir -p $out/share/doc/honk
 
     mv docs/{,honk-}intro.1
     mv docs/{,honk-}hfcs.1
@@ -47,8 +46,8 @@ buildGoModule rec {
 
     installManPage docs/honk.1 docs/honk.3 docs/honk.5 docs/honk.8 \
       docs/honk-intro.1 docs/honk-hfcs.1 docs/honk-vim.3 docs/honk-activitypub.7
-    mv docs/{*.html,*.txt,*.jpg,*.png} $out/share/doc/${pname}
-    mv views $out/share/${pname}
+    mv docs/{*.html,*.txt,*.jpg,*.png} $out/share/doc/honk
+    mv views $out/share/honk
   '';
 
   passthru.tests = {
@@ -56,11 +55,11 @@ buildGoModule rec {
   };
 
   meta = {
-    changelog = "https://humungus.tedunangst.com/r/honk/v/v${version}/f/docs/changelog.txt";
+    changelog = "https://humungus.tedunangst.com/r/honk/v/v${finalAttrs.version}/f/docs/changelog.txt";
     description = "ActivityPub server with minimal setup and support costs";
     homepage = "https://humungus.tedunangst.com/r/honk";
     license = lib.licenses.isc;
     mainProgram = "honk";
     maintainers = with lib.maintainers; [ huyngo ];
   };
-}
+})
