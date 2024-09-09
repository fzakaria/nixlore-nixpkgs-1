From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] xine-ui: 0.99.14 -> 0.99.14-unstable-2024-08-26
Date: Mon, 09 Sep 2024 16:37:20 +0000
Message-ID: <340813.patch.1f15da3c69db@nixpkgs.nixlore.dev>
In-Reply-To: <340813@nixpkgs.nixlore.dev>
References: <340813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340813/commits/1f15da3c69db0b60c74e85e92c2d5157319a682b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xine-ui/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index 84631a8c4579..d597c50e3b7f 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -1,7 +1,8 @@
 { lib
 , stdenv
-, fetchurl
+, fetchhg
 , autoreconfHook
+, perl
 , curl
 , libXext
 , libXft
@@ -23,11 +24,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xine-ui";
-  version = "0.99.14";
+  version = "0.99.14-unstable-2024-08-26";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/xine/xine-ui-${finalAttrs.version}.tar.xz";
-    hash = "sha256-1NSQ1c7OcOK7mEnJ5ILyz4evAwLUUbYUR2/cw2Qs2cM=";
+  src = fetchhg {
+    url = "http://hg.code.sf.net/p/xine/xine-ui";
+    rev = "2beaad6bb92e6732585f68af2e346a24e5ad53a5";
+    hash = "sha256-Y08JX9q4w6pSJRCa5mWN11BnA6mZJSO/yn3X8YyZ6E4=";
   };
 
   outputs = [ "out" "dev" "lib" "man" ];
@@ -36,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
     shared-mime-info
+    perl
   ];
 
   buildInputs = [
