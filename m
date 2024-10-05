From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] loco-cli: refactor meta
Date: Sat, 05 Oct 2024 21:54:16 +0000
Message-ID: <346745.patch.bfff467c608e@nixpkgs.nixlore.dev>
In-Reply-To: <346745@nixpkgs.nixlore.dev>
References: <346745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346745/commits/bfff467c608e9226d65a48172e70edd511b60d24
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loco-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/loco-cli/package.nix b/pkgs/by-name/lo/loco-cli/package.nix
index 161b9919c62c..453877f87782 100644
--- a/pkgs/by-name/lo/loco-cli/package.nix
+++ b/pkgs/by-name/lo/loco-cli/package.nix
@@ -17,12 +17,12 @@ rustPlatform.buildRustPackage rec {
   #Skip trycmd integration tests
   checkFlags = [ "--skip=cli_tests" ];
 
-  meta = with lib; {
-    mainProgram = "loco";
+  meta = {
     description = "Loco CLI is a powerful command-line tool designed to streamline the process of generating Loco websites";
     homepage = "https://loco.rs";
     changelog = "https://github.com/loco-rs/loco/blob/master/CHANGELOG.md";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ sebrut ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sebrut ];
+    mainProgram = "loco";
   };
 }
