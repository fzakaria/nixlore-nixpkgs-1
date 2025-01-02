From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fped: fix cross build
Date: Thu, 02 Jan 2025 18:12:03 +0000
Message-ID: <370322.patch.4293b7c00b21@nixpkgs.nixlore.dev>
In-Reply-To: <370322@nixpkgs.nixlore.dev>
References: <370322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370322/commits/4293b7c00b21e8d1604b1fea805ee733f5a39b4d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fped/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fp/fped/package.nix b/pkgs/by-name/fp/fped/package.nix
index b227dd8bb428..af8b7b69438d 100644
--- a/pkgs/by-name/fp/fped/package.nix
+++ b/pkgs/by-name/fp/fped/package.nix
@@ -21,6 +21,11 @@ stdenv.mkDerivation {
     sha256 = "0xv364a00zwxhd9kg1z9sch5y0cxnrhk546asspyb9bh58sdzfy7";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'pkg-config' '${stdenv.cc.targetPrefix}pkg-config'
+  '';
+
   # Workaround build failure on -fno-common toolchains:
   #   ld: postscript.o:postscript.h:29: multiple definition of
   #     `postscript_params'; fped.o:postscript.h:29: first defined here
@@ -43,6 +48,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
+    flex
     gtk2
   ];
 
