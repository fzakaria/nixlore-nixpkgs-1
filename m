From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] kgeotag: use stdenv.mkDerivation
Date: Mon, 14 Oct 2024 17:14:16 +0000
Message-ID: <348577.patch.1513db9ef98b@nixpkgs.nixlore.dev>
In-Reply-To: <348577@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577/commits/1513db9ef98b2b3cb3fbf9daf66691747809dab2
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #180841
---
 pkgs/by-name/kg/kgeotag/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kg/kgeotag/package.nix b/pkgs/by-name/kg/kgeotag/package.nix
index c894c991187a..0bae59719e7f 100644
--- a/pkgs/by-name/kg/kgeotag/package.nix
+++ b/pkgs/by-name/kg/kgeotag/package.nix
@@ -1,6 +1,6 @@
-{ cmake, extra-cmake-modules, fetchFromGitLab, lib, libsForQt5 }:
+{ stdenv, cmake, extra-cmake-modules, fetchFromGitLab, lib, libsForQt5 }:
 
-libsForQt5.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "kgeotag";
   version = "1.5.0";
 
@@ -12,7 +12,7 @@ libsForQt5.mkDerivation rec {
     hash = "sha256-G9SyGvoSOL6nsWnMuSIUSFHFUwZUzExBJBkKN46o8GI=";
   };
 
-  nativeBuildInputs = [ cmake extra-cmake-modules ];
+  nativeBuildInputs = [ cmake extra-cmake-modules libsForQt5.wrapQtAppsHook ];
 
   buildInputs = [ libsForQt5.libkexiv2 libsForQt5.marble ];
 
