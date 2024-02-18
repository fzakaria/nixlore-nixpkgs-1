From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] gitbutler: Use correct executable name
Date: Sun, 18 Feb 2024 05:35:22 +0000
Message-ID: <289664.patch.73066447d0aa@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/73066447d0aad06b6b86e1f86d0e482705a54c71
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 61d6ab8ce09c..792377075969 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage rec {
       genericName = "Git client";
       categories = [ "Development" ];
       comment = meta.description;
-      exec = "GitButler";
+      exec = meta.mainProgram;
       icon = "gitbutler";
       terminal = false;
       type = "Application";
@@ -82,5 +82,6 @@ rustPlatform.buildRustPackage rec {
   meta = gitbutler-ui.meta // {
     description = "A Git client for simultaneous branches on top of your existing workflow.";
     platforms = with lib.platforms; linux ++ darwin;
+    mainProgram = "gitbutler-app";
   };
 }
