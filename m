From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] upx: add version test
Date: Mon, 11 Dec 2023 14:32:22 +0000
Message-ID: <273553.patch.a05a7e90fa4e@nixpkgs.nixlore.dev>
In-Reply-To: <273553@nixpkgs.nixlore.dev>
References: <273553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273553/commits/a05a7e90fa4e66e16f4f727e037257ee9b7a66c0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3ca45e2bbb1dfcece5222c5cb7a7642542ec49cb)
---
 pkgs/tools/compression/upx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/compression/upx/default.nix b/pkgs/tools/compression/upx/default.nix
index 4ef5a90e219f..6c22984b3641 100644
--- a/pkgs/tools/compression/upx/default.nix
+++ b/pkgs/tools/compression/upx/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , cmake
 , nix-update-script
+, testers
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
   };
 
   meta = with lib; {
