From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] privatebin: refactor
Date: Wed, 05 Feb 2025 02:25:14 +0000
Message-ID: <379472.patch.68289b3eb46c@nixpkgs.nixlore.dev>
In-Reply-To: <379472@nixpkgs.nixlore.dev>
References: <379472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379472/commits/68289b3eb46ce5e923826a69e5eba467991ae21d
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 277e7814853e3ad5020d0f5f8323c83c4216fffa)
---
 pkgs/by-name/pr/privatebin/package.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/privatebin/package.nix b/pkgs/by-name/pr/privatebin/package.nix
index 4f71ef5cf813..c8efe2675dd8 100644
--- a/pkgs/by-name/pr/privatebin/package.nix
+++ b/pkgs/by-name/pr/privatebin/package.nix
@@ -3,11 +3,13 @@
   stdenvNoCC,
   fetchFromGitHub,
   nixosTests,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "privatebin";
   version = "1.7.5";
+
   src = fetchFromGitHub {
     owner = "PrivateBin";
     repo = "PrivateBin";
@@ -22,13 +24,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests = nixosTests.privatebin;
+  passthru = {
+    tests = nixosTests.privatebin;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     changelog = "https://github.com/PrivateBin/PrivateBin/releases/tag/${finalAttrs.version}";
-    description = "Minimalist, open source online pastebin where the server has zero knowledge of pasted data.";
+    description = "Minimalist, open source online pastebin where the server has zero knowledge of pasted data";
     homepage = "https://privatebin.info";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.savyajha ];
+    license = with lib.licenses; [
+      # privatebin
+      zlib
+      # dependencies, see https://github.com/PrivateBin/PrivateBin/blob/master/LICENSE.md
+      gpl2Only
+      bsd3
+      mit
+      asl20
+      cc-by-40
+    ];
+    maintainers = with lib.maintainers; [
+      savyajha
+      defelo
+    ];
   };
 })
