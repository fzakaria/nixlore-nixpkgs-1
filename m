From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twmn: unstable-2018-10-01 -> 2025_03_06
Date: Fri, 02 May 2025 23:08:21 +0000
Message-ID: <403777.patch.981388a79fba@nixpkgs.nixlore.dev>
In-Reply-To: <403777@nixpkgs.nixlore.dev>
References: <403777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403777/commits/981388a79fba6187198ebf4e82756c3995f7a806
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sboli/twmn/compare/80f48834ef1a07087505b82358308ee2374b6dfb...2025_03_06
---
 pkgs/applications/misc/twmn/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/twmn/default.nix b/pkgs/applications/misc/twmn/default.nix
index 6a55e9ecdcbf..bdf7ec15c384 100644
--- a/pkgs/applications/misc/twmn/default.nix
+++ b/pkgs/applications/misc/twmn/default.nix
@@ -3,21 +3,20 @@
   mkDerivation,
   fetchFromGitHub,
   qtbase,
-  qtx11extras,
   qmake,
   pkg-config,
   boost,
 }:
 
-mkDerivation {
+mkDerivation rec {
   pname = "twmn";
-  version = "unstable-2018-10-01";
+  version = "2025_03_06";
 
   src = fetchFromGitHub {
     owner = "sboli";
     repo = "twmn";
-    rev = "80f48834ef1a07087505b82358308ee2374b6dfb";
-    sha256 = "0mpjvp800x07lp9i3hfcc5f4bqj1fj4w3dyr0zwaxc6wqmm0fdqz";
+    tag = version;
+    hash = "sha256-JQhONBcTJUzsKJY6YstC6HB4d/t8vf155/lN4UUv4l4=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +25,6 @@ mkDerivation {
   ];
   buildInputs = [
     qtbase
-    qtx11extras
     boost
   ];
 
