From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] libmatroska: modernize
Date: Wed, 12 Jun 2024 04:21:45 +0000
Message-ID: <319214.patch.9f208ba029ab@nixpkgs.nixlore.dev>
In-Reply-To: <319214@nixpkgs.nixlore.dev>
References: <319214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319214/commits/9f208ba029abfc35a91882f48ffb5db6fe87dcd5
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/208242
---
 pkgs/by-name/li/libmatroska/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libmatroska/package.nix b/pkgs/by-name/li/libmatroska/package.nix
index c0eff6538e40..bb64b1bb635f 100644
--- a/pkgs/by-name/li/libmatroska/package.nix
+++ b/pkgs/by-name/li/libmatroska/package.nix
@@ -3,8 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  pkg-config,
   libebml,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "Matroska-Org";
     repo = "libmatroska";
     rev = "release-${version}";
-    sha256 = "sha256-hfu3Q1lIyMlWFWUM2Pu70Hie0rlQmua7Kq8kSIWnfHE=";
+    hash = "sha256-hfu3Q1lIyMlWFWUM2Pu70Hie0rlQmua7Kq8kSIWnfHE=";
   };
 
   nativeBuildInputs = [
@@ -30,11 +30,12 @@ stdenv.mkDerivation rec {
     "-DCMAKE_INSTALL_PREFIX="
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Library to parse Matroska files";
     homepage = "https://matroska.org/";
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [ getchoo ];
-    platforms = platforms.unix;
+    changelog = "https://github.com/Matroska-Org/libmatroska/blob/${src.rev}/NEWS.md";
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ getchoo ];
+    platforms = lib.platforms.unix;
   };
 }
