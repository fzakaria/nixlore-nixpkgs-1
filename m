From: "ihaveahax" <ian@ianburgwin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hactool: fix windows cross-compilation
Date: Fri, 10 Jan 2025 22:52:40 +0000
Message-ID: <372773.patch.67899eb5e4cd@nixpkgs.nixlore.dev>
In-Reply-To: <372773@nixpkgs.nixlore.dev>
References: <372773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372773/commits/67899eb5e4cde31f6049537269cfdf5a9c62f63f
X-GitHub-Login: ihaveamac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hactool was already building for Windows, but the install was failing on
the .exe suffix. This also changes platforms to `platforms.all`.
---
 pkgs/by-name/ha/hactool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hactool/package.nix b/pkgs/by-name/ha/hactool/package.nix
index 815fdfb87c58..e38290f51285 100644
--- a/pkgs/by-name/ha/hactool/package.nix
+++ b/pkgs/by-name/ha/hactool/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   installPhase = ''
-    install -D hactool $out/bin/hactool
+    install -D hactool${stdenv.targetPlatform.extensions.executable} $out/bin/hactool${stdenv.targetPlatform.extensions.executable}
   '';
 
   meta = with lib; {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     longDescription = "A tool to view information about, decrypt, and extract common file formats for the Nintendo Switch, especially Nintendo Content Archives";
     license = licenses.isc;
     maintainers = [ ];
-    platforms = platforms.unix;
+    platforms = platforms.all;
     mainProgram = "hactool";
   };
 }
