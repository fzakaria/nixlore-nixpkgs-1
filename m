From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-task: add updateScript
Date: Fri, 15 Nov 2024 17:19:34 +0000
Message-ID: <356228.patch.999ba9fd30ed@nixpkgs.nixlore.dev>
In-Reply-To: <356228@nixpkgs.nixlore.dev>
References: <356228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356228/commits/999ba9fd30ed607b8df94d8ce8429625893d64c4
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-task/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-task/package.nix b/pkgs/by-name/go/go-task/package.nix
index 4a122d634874..17f4c91658a4 100644
--- a/pkgs/by-name/go/go-task/package.nix
+++ b/pkgs/by-name/go/go-task/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , installShellFiles
 , testers
+, nix-update-script
 , go-task
 }:
 
@@ -46,10 +47,14 @@ buildGoModule rec {
       --replace-fail '#compdef task' '#compdef task go-task'
   '';
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = go-task;
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = go-task;
+      };
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
