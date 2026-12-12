From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xbase: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:37:59 +0000
Message-ID: <601270.patch.5cbcb86cd253@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270/commits/5cbcb86cd25310f59cb9170428697bcf71cfa694
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbase/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xb/xbase/package.nix b/pkgs/by-name/xb/xbase/package.nix
index e149e9f0ecf6..374e8bc781f0 100644
--- a/pkgs/by-name/xb/xbase/package.nix
+++ b/pkgs/by-name/xb/xbase/package.nix
@@ -13,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "17287kz1nmmm64y7zp9nhhl7slzlba09h6cc83w4mvsqwd9w882r";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   prePatch = "find . -type f -not -name configure -print0 | xargs -0 chmod -x";
   patches = [
     ./xbase-fixes.patch
@@ -34,6 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i '1i#include <cstdarg>' xbase64/xbstring.cpp
   '';
 
+  # xbase64-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/xbase64-config
+  '';
+
   meta = {
     homepage = "https://sourceforge.net/projects/xdb/";
     description = "C++ class library formerly known as XDB";
