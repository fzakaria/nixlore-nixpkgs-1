From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dependency-track: nix-update specify frontend subpackage
Date: Tue, 18 Feb 2025 08:13:50 +0000
Message-ID: <383047.patch.162c199180bd@nixpkgs.nixlore.dev>
In-Reply-To: <383047@nixpkgs.nixlore.dev>
References: <383047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383047/commits/162c199180bd69b214e8f58ebc14200f13594f3c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exec

(cherry picked from commit d40f8a170b6c70fff374937242344ddbff72bdcd)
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
