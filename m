From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mcrypt: fix build on darwin
Date: Fri, 24 Nov 2023 09:49:29 +0000
Message-ID: <269600.patch.986d96a355c4@nixpkgs.nixlore.dev>
In-Reply-To: <269600@nixpkgs.nixlore.dev>
References: <269600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269600/commits/986d96a355c41d39245368e43c5f1707047d4908
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mcrypt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/misc/mcrypt/default.nix b/pkgs/tools/misc/mcrypt/default.nix
index ef5b8e56fa0a..c5013eb46a04 100644
--- a/pkgs/tools/misc/mcrypt/default.nix
+++ b/pkgs/tools/misc/mcrypt/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libmcrypt libmhash ];
 
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration";
+  };
+
   meta = {
     description = "Replacement for old UNIX crypt(1)";
     longDescription = ''
