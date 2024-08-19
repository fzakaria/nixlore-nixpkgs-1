From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lsd: remove `with lib;`
Date: Mon, 19 Aug 2024 17:15:43 +0000
Message-ID: <335862.patch.77e7f01746d4@nixpkgs.nixlore.dev>
In-Reply-To: <335862@nixpkgs.nixlore.dev>
References: <335862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335862/commits/77e7f01746d43d853a5194139b35821186f190bd
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/ls/lsd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
index 4561129e9d18..af82521bc7ed 100644
--- a/pkgs/by-name/ls/lsd/package.nix
+++ b/pkgs/by-name/ls/lsd/package.nix
@@ -45,11 +45,11 @@ rustPlatform.buildRustPackage rec {
 
   passthru.tests.version = testers.testVersion { package = lsd; };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/lsd-rs/lsd";
     description = "Next gen ls command";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       zowoq
       SuperSandro2000
     ];
