From: "jolheiser" <git@jolheiser.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git-pr: update package license and output, add jolheiser to maintainers
Date: Fri, 04 Apr 2025 16:21:30 +0000
Message-ID: <396070.patch.74b6c3d3854e@nixpkgs.nixlore.dev>
In-Reply-To: <396070@nixpkgs.nixlore.dev>
References: <396070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396070/commits/74b6c3d3854eaa8b5b3a70a96c55374cc54f5060
X-GitHub-Login: jolheiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license has always been MIT, this commit just updates the meta to reflect that.

There is also a web output that is now renamed similarly to the ssh binary.

Signed-off-by: jolheiser <git@jolheiser.com>
---
 pkgs/by-name/gi/git-pr/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-pr/package.nix b/pkgs/by-name/gi/git-pr/package.nix
index eb7b97817832..abfd057f27a8 100644
--- a/pkgs/by-name/gi/git-pr/package.nix
+++ b/pkgs/by-name/gi/git-pr/package.nix
@@ -19,13 +19,17 @@ buildGoModule rec {
 
   postInstall = ''
     mv $out/bin/ssh $out/bin/git-ssh
+    mv $out/bin/web $out/bin/git-web
   '';
 
   meta = {
     homepage = "https://pr.pico.sh";
     description = "Simple git collaboration tool";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    mainProgram = "git-pr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      jolheiser
+    ];
+    mainProgram = "git-ssh";
   };
 }
