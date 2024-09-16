From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icu: set pname+version
Date: Mon, 16 Sep 2024 14:07:39 +0000
Message-ID: <342317.patch.8f1e2b148f8f@nixpkgs.nixlore.dev>
In-Reply-To: <342317@nixpkgs.nixlore.dev>
References: <342317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342317/commits/8f1e2b148f8fcce2f7dd1a5cd0a8dfbdef3e1572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To allow other packages to access version just like pkgs.icu.version
---
 pkgs/development/libraries/icu/make-icu.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/icu/make-icu.nix b/pkgs/development/libraries/icu/make-icu.nix
index 575f184c163f..82ecefa6ab63 100644
--- a/pkgs/development/libraries/icu/make-icu.nix
+++ b/pkgs/development/libraries/icu/make-icu.nix
@@ -59,7 +59,7 @@ let
   };
 
   realAttrs = baseAttrs // {
-    name = pname + "-" + version;
+    inherit pname version;
 
     outputs = [ "out" "dev" ] ++ lib.optional withStatic "static";
     outputBin = "dev";
@@ -93,7 +93,8 @@ let
   };
 
   buildRootOnlyAttrs = baseAttrs // {
-    name = pname + "-build-root-" + version;
+    pname = pname + "-build-root";
+    inherit version;
 
     preConfigure = baseAttrs.preConfigure + ''
       mkdir build
