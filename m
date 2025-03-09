From: "Melody Kelly" <melody@melody.blue>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ART: Switch to new GitHub repository
Date: Sun, 09 Mar 2025 04:54:35 +0000
Message-ID: <388366.patch.3d4794f985a8@nixpkgs.nixlore.dev>
In-Reply-To: <388366@nixpkgs.nixlore.dev>
References: <388366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388366/commits/3d4794f985a8d46388786b269960a8dacf19b0c8
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ART has moved to GitHub as the primary repository

https://discuss.pixls.us/t/a-new-home-for-art/47058
---
 pkgs/by-name/ar/art/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index c6ac2033d256..4e9c25474758 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromBitbucket,
+  fetchFromGitHub,
   cmake,
   pkg-config,
   util-linux,
@@ -39,12 +39,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "art";
+  pname = "ART";
   version = "1.24.2";
 
-  src = fetchFromBitbucket {
-    owner = "agriggio";
-    repo = "art";
+  src = fetchFromGitHub {
+    owner = "artpixls";
+    repo = "ART";
     rev = version;
     hash = "sha256-TpjmmDeXuxnlvCimsq6mZZk15VOVU3WGrPd3vmcIClI=";
   };
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A raw converter based on RawTherapee";
-    homepage = "https://bitbucket.org/agriggio/art/";
+    homepage = "http://art.pixls.us/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ paperdigits ];
     mainProgram = "art";
