From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sng: 1.1.0 -> 1.1.1
Date: Wed, 18 Sep 2024 14:11:41 +0000
Message-ID: <342809.patch.a4b3d54e409f@nixpkgs.nixlore.dev>
In-Reply-To: <342809@nixpkgs.nixlore.dev>
References: <342809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342809/commits/a4b3d54e409f5f7b34a1fce4527f51e0f4e8af4b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sng/package.nix | 25 ++++++++++++++++++++-----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sn/sng/package.nix b/pkgs/by-name/sn/sng/package.nix
index 886ff566509c..544a07165d2d 100644
--- a/pkgs/by-name/sn/sng/package.nix
+++ b/pkgs/by-name/sn/sng/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  asciidoctor,
   fetchurl,
   libpng,
   netpbm,
@@ -8,16 +9,27 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sng";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchurl {
-    url = "mirror://sourceforge/sng/sng-${finalAttrs.version}.tar.gz";
-    hash = "sha256-EZxVhwwdG9xl996dvGKSnMsMMBwvt59332P11HfzRhk=";
+    url = "mirror://sourceforge/sng/sng-${finalAttrs.version}.tar.xz";
+    hash = "sha256-yb37gPWhfbGquTN7rtZKjr6lwN34KRXGiHuM+4fs5h4=";
   };
 
+  nativeBuildInputs = [ asciidoctor ];
+
   buildInputs = [ libpng ];
 
-  configureFlags = [ "--with-rgbtxt=${netpbm.out}/share/netpbm/misc/rgb.txt" ];
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  makeFlags = [
+    "prefix=$(out)"
+    "MANDIR=$(outputMan)/share/man"
+    "RGBTXT=${netpbm.out}/share/netpbm/misc/rgb.txt"
+  ];
 
   strictDeps = true;
 
@@ -26,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Minilanguage designed to represent the entire contents of a PNG file in an editable form";
     license = lib.licenses.zlib;
     mainProgram = "sng";
-    maintainers = with lib.maintainers; [ dezgeg ];
+    maintainers = with lib.maintainers; [
+      dezgeg
+      AndersonTorres
+    ];
     platforms = lib.platforms.unix;
   };
 })
