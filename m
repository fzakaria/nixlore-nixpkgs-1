From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dependency-track: nix-update specify frontend subpackage
Date: Sat, 15 Feb 2025 14:18:36 +0000
Message-ID: <382319.patch.d40f8a170b6c@nixpkgs.nixlore.dev>
In-Reply-To: <382319@nixpkgs.nixlore.dev>
References: <382319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382319/commits/d40f8a170b6c70fff374937242344ddbff72bdcd
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exec
---
 pkgs/by-name/de/dependency-track/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
index 579fb99badf0..41ada6fbcf40 100644
--- a/pkgs/by-name/de/dependency-track/package.nix
+++ b/pkgs/by-name/de/dependency-track/package.nix
@@ -106,11 +106,16 @@ maven.buildMavenPackage rec {
 
   passthru = {
     # passthru for nix-update
-    inherit (frontend) npmDeps;
+    inherit frontend;
     tests = {
       inherit (nixosTests) dependency-track;
     };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "-s"
+        "frontend"
+      ];
+    };
   };
 
   meta = {
