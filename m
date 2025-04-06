From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] analog: use nixpkgs libraries (png, jpeg, zlib, bz2)
Date: Sun, 06 Apr 2025 23:54:13 +0000
Message-ID: <396688.patch.a729a402c369@nixpkgs.nixlore.dev>
In-Reply-To: <396688@nixpkgs.nixlore.dev>
References: <396688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396688/commits/a729a402c3695a36dd70e159013d7d70412808bb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes darwin build that failed when building in-tree zlib and
libpng.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/an/analog/package.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/analog/package.nix b/pkgs/by-name/an/analog/package.nix
index 11777f147a24..add6dff6eebd 100644
--- a/pkgs/by-name/an/analog/package.nix
+++ b/pkgs/by-name/an/analog/package.nix
@@ -2,6 +2,10 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bzip2,
+  gd,
+  libjpeg,
+  libpng,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,11 +19,21 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-NCturEibnpl6+paUZezksHzP33WtAzfIolvBLeEHXjY=";
   };
 
+  buildInputs = [
+    bzip2
+    gd
+    libjpeg
+    libpng
+  ];
+
   postPatch = ''
     sed -i src/anlghead.h \
       -e "s|#define DEFAULTCONFIGFILE .*|#define DEFAULTCONFIGFILE \"$out/etc/analog.cfg\"|g" \
       -e "s|#define LANGDIR .*|#define LANGDIR \"$out/share/${pname}/lang/\"|g"
-    substituteInPlace src/Makefile --replace "gcc" "${stdenv.cc.targetPrefix}cc"
+    substituteInPlace src/Makefile \
+      --replace-fail "gcc" "${stdenv.cc.targetPrefix}cc" \
+      --replace-fail "LIBS = -lm" "LIBS = -lm -lpng -lgd -ljpeg -lz -lbz2" \
+      --replace-fail "DEFS =" "DEFS = -DHAVE_GD -DHAVE_ZLIB -DHAVE_BZLIB"
   '';
 
   installPhase = ''
