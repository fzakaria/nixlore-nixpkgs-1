From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] colordiff: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:22:03 +0000
Message-ID: <601098.patch.ceeff61a120d@nixpkgs.nixlore.dev>
In-Reply-To: <601098@nixpkgs.nixlore.dev>
References: <601098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601098/commits/ceeff61a120da2e97c37b3d499b3a2fded9f7b96
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colordiff/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/colordiff/package.nix b/pkgs/by-name/co/colordiff/package.nix
index 17def3b74ae0..ffa4ac2ea419 100644
--- a/pkgs/by-name/co/colordiff/package.nix
+++ b/pkgs/by-name/co/colordiff/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   docbook_xml_dtd_412,
   docbook_xsl,
   perl,
@@ -21,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ZFxBY/QrKlRC7glEGWpB/79Jup0e4RCnS82Ct6lhK4Y=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     docbook_xml_dtd_412
     docbook_xsl
@@ -29,7 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     xmlto
   ];
 
-  buildInputs = [ perl ];
+  buildInputs = [
+    bashNonInteractive # Shebang of cdiff
+    perl # Shebang of colordiff
+  ];
 
   postPatch = ''
     substituteInPlace Makefile \
