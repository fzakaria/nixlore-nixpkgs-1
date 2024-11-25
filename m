From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] horizon-eda: fix build
Date: Mon, 25 Nov 2024 08:04:18 +0000
Message-ID: <358910.patch.ab380b8d228f@nixpkgs.nixlore.dev>
In-Reply-To: <358910@nixpkgs.nixlore.dev>
References: <358910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358910/commits/ab380b8d228f71bc17337a74976e5b37ab296676
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
