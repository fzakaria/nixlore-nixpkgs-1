From: "ipoupaille" <36363815+ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "cnijfilter_2_80: Fix build"
Date: Sat, 21 Jun 2025 07:45:43 +0000
Message-ID: <418658.patch.698f8c73450f@nixpkgs.nixlore.dev>
In-Reply-To: <418658@nixpkgs.nixlore.dev>
References: <418658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418658/commits/698f8c73450fa37cbf015d94d2f447b22717e57b
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 56bd205ea64b5aa0bd8052f3ddcce643e6d637a4.
---
 pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
index 7b32751b4e0f..85b02e6620df 100644
--- a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
+++ b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
@@ -1,5 +1,5 @@
 {
-  gcc13Stdenv,
+  stdenv,
   lib,
   fetchzip,
   autoconf,
@@ -17,7 +17,7 @@
   file included in the tarball
 */
 
-gcc13Stdenv.mkDerivation {
+stdenv.mkDerivation {
   pname = "cnijfilter";
 
   /*
