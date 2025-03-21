From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] snac2: switch to `finalAttrs`
Date: Fri, 21 Mar 2025 08:19:40 +0000
Message-ID: <391755.patch.05b0fea69af3@nixpkgs.nixlore.dev>
In-Reply-To: <391755@nixpkgs.nixlore.dev>
References: <391755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391755/commits/05b0fea69af35eddf0d73e068c196c335fd3e010
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snac2/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sn/snac2/package.nix b/pkgs/by-name/sn/snac2/package.nix
index 7a12b94f9168..35c5559353e4 100644
--- a/pkgs/by-name/sn/snac2/package.nix
+++ b/pkgs/by-name/sn/snac2/package.nix
@@ -9,15 +9,15 @@
   snac2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "snac2";
   version = "2.73";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "grunfink";
-    repo = pname;
-    rev = version;
+    repo = "snac2";
+    tag = finalAttrs.version;
     hash = "sha256-5LKDwp5f5BWhm+9uVBlv3mJpLLQ+ETP9lcRXlfD579Y=";
   };
 
@@ -38,18 +38,18 @@ stdenv.mkDerivation rec {
   passthru = {
     tests.version = testers.testVersion {
       package = snac2;
-      command = "${meta.mainProgram} || true";
+      command = "${finalAttrs.meta.mainProgram} || true";
     };
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
-    homepage = "https://codeberg.org/grunfink/snac2";
+  meta = {
+    changelog = "https://codeberg.org/grunfink/snac2/src/tag/${finalAttrs.version}/RELEASE_NOTES.md";
     description = "Simple, minimalistic ActivityPub instance (2.x, C)";
-    changelog = "https://codeberg.org/grunfink/snac2/src/tag/${version}/RELEASE_NOTES.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ misuzu ];
-    platforms = platforms.unix;
+    homepage = "https://codeberg.org/grunfink/snac2";
+    license = lib.licenses.mit;
     mainProgram = "snac";
+    maintainers = with lib.maintainers; [ misuzu ];
+    platforms = lib.platforms.unix;
   };
-}
+})
