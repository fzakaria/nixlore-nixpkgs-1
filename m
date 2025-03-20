From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] treewide: set bundle attribute on all darwin JDKs
Date: Thu, 20 Mar 2025 20:36:48 +0000
Message-ID: <391655.patch.1c0e0489bfb4@nixpkgs.nixlore.dev>
In-Reply-To: <391655@nixpkgs.nixlore.dev>
References: <391655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391655/commits/1c0e0489bfb4ffc440808b4945a3e7d8564880d2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix | 1 +
 pkgs/development/compilers/zulu/common.nix                 | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
index c4234ab3fda9..d3eeeb01e9eb 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
@@ -67,6 +67,7 @@ let
     passthru = {
       jre = result;
       home = result;
+      bundle = result;
     };
 
     meta = with lib; {
diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index 1db9ba9b625d..0f777e34fe08 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -174,6 +174,7 @@ let
       })
       // {
         home = jdk;
+        bundle = "${jdk}/zulu-${lib.versions.major version}.jdk";
       };
 
     meta = {
