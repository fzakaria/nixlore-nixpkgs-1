From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-content-hub: Fix example moving after project rename
Date: Sun, 05 Jan 2025 22:44:27 +0000
Message-ID: <371282.patch.c745ca0083b2@nixpkgs.nixlore.dev>
In-Reply-To: <371282@nixpkgs.nixlore.dev>
References: <371282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371282/commits/c745ca0083b2e4f2d1d3746a0df9d6d73e873ca0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix b/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix
index a2bb44340024..753dc120f3cf 100644
--- a/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelChecking = false;
 
   preFixup = ''
-    for exampleExe in content-hub-test-{importer,exporter,sharer}; do
+    for exampleExe in lomiri-content-hub-test-{importer,exporter,sharer}; do
       moveToOutput bin/$exampleExe $examples
       moveToOutput share/applications/$exampleExe.desktop $examples
     done
