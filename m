From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] musikcube: modernize
Date: Mon, 08 Jul 2024 09:21:40 +0000
Message-ID: <325482.patch.d801915b529b@nixpkgs.nixlore.dev>
In-Reply-To: <325482@nixpkgs.nixlore.dev>
References: <325482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325482/commits/d801915b529bd03ef853555176e3cfaf44ab563e
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musikcube/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/musikcube/package.nix b/pkgs/by-name/mu/musikcube/package.nix
index 28a97cabc057..af318e978122 100644
--- a/pkgs/by-name/mu/musikcube/package.nix
+++ b/pkgs/by-name/mu/musikcube/package.nix
@@ -34,14 +34,14 @@
 let
   ffmpeg = ffmpeg_7-headless;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "musikcube";
   version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "clangen";
-    repo = pname;
-    rev = version;
+    repo = "musikcube";
+    rev = finalAttrs.version;
     hash = "sha512-Yqh35hyGzGZlh4UoHK0MGYBa+zugYJg3F+8F223saTdDChiX4cSncroSTexRyJVGm7EE8INNJoXg3HU6bZ08lA==";
   };
 
@@ -90,8 +90,8 @@ stdenv.mkDerivation rec {
   cmakeFlags = [ "-DDISABLE_STRIP=true" ];
 
   postFixup = lib.optionalString stdenv.isDarwin ''
-    install_name_tool -add_rpath $out/share/${pname} $out/share/${pname}/${pname}
-    install_name_tool -add_rpath $out/share/${pname} $out/share/${pname}/${pname}d
+    install_name_tool -add_rpath $out/share/musikcube $out/share/musikcube/musikcube
+    install_name_tool -add_rpath $out/share/musikcube $out/share/musikcube/musikcubed
   '';
 
   meta = {
@@ -101,7 +101,8 @@ stdenv.mkDerivation rec {
       aanderse
       afh
     ];
+    mainProgram = "musikcube";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
   };
-}
+})
