From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-ci-local: add version test
Date: Tue, 23 Apr 2024 01:16:39 +0000
Message-ID: <306146.patch.97f90494c8ce@nixpkgs.nixlore.dev>
In-Reply-To: <306146@nixpkgs.nixlore.dev>
References: <306146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306146/commits/97f90494c8ced5f9902ee05ad281c9324f159f0c
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-ci-local/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
index 0be8da2880ab..a63a2b3dfa26 100644
--- a/pkgs/by-name/gi/gitlab-ci-local/package.nix
+++ b/pkgs/by-name/gi/gitlab-ci-local/package.nix
@@ -2,6 +2,8 @@
 , fetchFromGitHub
 , lib
 , nix-update-script
+, gitlab-ci-local
+, testers
 }:
 
 buildNpmPackage rec {
@@ -23,7 +25,12 @@ buildNpmPackage rec {
       --replace-fail "npm run cleanup" "true"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = gitlab-ci-local;
+    };
+  };
 
   meta = with lib;{
     description = "Run gitlab pipelines locally as shell executor or docker executor";
