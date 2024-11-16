From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swayimg: add nix-update-script
Date: Sat, 16 Nov 2024 15:51:49 +0000
Message-ID: <356503.patch.6936e23b05cd@nixpkgs.nixlore.dev>
In-Reply-To: <356503@nixpkgs.nixlore.dev>
References: <356503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356503/commits/6936e23b05cd015e9661ed0930cbf2fb18987409
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayimg/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swayimg/package.nix b/pkgs/by-name/sw/swayimg/package.nix
index d11917e3c84c..3002deea0e31 100644
--- a/pkgs/by-name/sw/swayimg/package.nix
+++ b/pkgs/by-name/sw/swayimg/package.nix
@@ -24,6 +24,7 @@
   openexr_3,
   bash-completion,
   testers,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "swayimg";
@@ -73,8 +74,12 @@ stdenv.mkDerivation (finalAttrs: {
     openexr_3
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
