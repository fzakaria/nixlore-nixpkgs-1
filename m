From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sage: unpin python
Date: Wed, 09 Jul 2025 16:36:50 +0000
Message-ID: <423832.patch.ad869be25a8d@nixpkgs.nixlore.dev>
In-Reply-To: <423832@nixpkgs.nixlore.dev>
References: <423832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423832/commits/ad869be25a8db63ab578f1c36ac3ba0846837bec
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 9944fed2501ba6e3bbfa1862d33f12b2f81927d2.
---
 pkgs/by-name/sa/sage/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sage/package.nix b/pkgs/by-name/sa/sage/package.nix
index 50ba8c2b6d01..0244119055cd 100644
--- a/pkgs/by-name/sa/sage/package.nix
+++ b/pkgs/by-name/sa/sage/package.nix
@@ -12,9 +12,8 @@
 let
   inherit (pkgs) symlinkJoin callPackage nodePackages;
 
-  # TODO: unpin python when #416039 reaches master
-  python3 = pkgs.python312 // {
-    pkgs = pkgs.python312.pkgs.overrideScope (
+  python3 = pkgs.python3 // {
+    pkgs = pkgs.python3.pkgs.overrideScope (
       self: super: {
         # `sagelib`, i.e. all of sage except some wrappers and runtime dependencies
         sagelib = self.callPackage ./sagelib.nix {
