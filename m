From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] horizon-eda: fix build
Date: Wed, 27 Nov 2024 21:12:19 +0000
Message-ID: <359670.patch.5bea575bfa45@nixpkgs.nixlore.dev>
In-Reply-To: <359670@nixpkgs.nixlore.dev>
References: <359670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359670/commits/5bea575bfa45c0f50aa6939dff9e846f7a41affb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab380b8d228f71bc17337a74976e5b37ab296676)
---
 pkgs/by-name/ho/horizon-eda/base.nix    | 6 ++++++
 pkgs/by-name/ho/horizon-eda/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/by-name/ho/horizon-eda/base.nix b/pkgs/by-name/ho/horizon-eda/base.nix
index 4e504a0027b8..31c980998aa4 100644
--- a/pkgs/by-name/ho/horizon-eda/base.nix
+++ b/pkgs/by-name/ho/horizon-eda/base.nix
@@ -55,6 +55,12 @@ rec {
     sqlite
   ];
 
+  env = {
+    NIX_CFLAGS_COMPILE = toString [
+      "-fpermissive"
+    ];
+  };
+
   CASROOT = opencascade-occt;
 
   meta = {
diff --git a/pkgs/by-name/ho/horizon-eda/package.nix b/pkgs/by-name/ho/horizon-eda/package.nix
index 92ebc186e8fa..069adb345593 100644
--- a/pkgs/by-name/ho/horizon-eda/package.nix
+++ b/pkgs/by-name/ho/horizon-eda/package.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
     src
     meta
     CASROOT
+    env
     ;
 
   # provide base for python module
