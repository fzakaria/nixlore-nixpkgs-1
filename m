From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] gitbutler: Use upstream binary name
Date: Sun, 18 Feb 2024 05:35:27 +0000
Message-ID: <289664.patch.bbbaf5915532@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/bbbaf591553266556ba94dd871a3be8dded0fdb1
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 2b4da3d3d5b1..bc3dfab710b5 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -59,6 +59,8 @@ rustPlatform.buildRustPackage rec {
   '';
 
   postInstall = ''
+    mv "$out"/bin/{gitbutler-app,'${meta.mainProgram}'}
+
     for size in 128x128@2x 128x128 32x32; do
       install -DT "gitbutler-app/icons/$size.png" "$out/share/icons/hicolor/$size/apps/gitbutler.png"
     done
@@ -81,6 +83,6 @@ rustPlatform.buildRustPackage rec {
   meta = gitbutler-ui.meta // {
     description = "A Git client for simultaneous branches on top of your existing workflow.";
     platforms = with lib.platforms; linux ++ darwin;
-    mainProgram = "gitbutler-app";
+    mainProgram = "git-butler";
   };
 }
