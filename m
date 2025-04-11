From: "April Schleck" <april@exclusivelyducks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: fix update script not passing the current version
Date: Fri, 11 Apr 2025 02:04:17 +0000
Message-ID: <397855.patch.dbade17f8c47@nixpkgs.nixlore.dev>
In-Reply-To: <397855@nixpkgs.nixlore.dev>
References: <397855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397855/commits/dbade17f8c47f6e6f6e9b7d8f73d4fe74115f9bb
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
index 8c2c62c12862..bbeb01b8fc63 100644
--- a/pkgs/tools/admin/google-cloud-sdk/default.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/default.nix
@@ -18,6 +18,7 @@
   callPackage,
   installShellFiles,
   with-gce ? false,
+  writeShellScript,
 }:
 
 let
@@ -145,7 +146,10 @@ stdenv.mkDerivation rec {
 
   passthru = {
     inherit components withExtraComponents;
-    updateScript = ./update.sh;
+    updateScript = writeShellScript "update.sh" ''
+      UPDATE_NIX_OLD_VERSION="${version}" \
+        ./pkgs/tools/admin/google-cloud-sdk/update.sh;
+    '';
   };
 
   meta = with lib; {
