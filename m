From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] libxml2: 2.11.7 -> 2.11.8
Date: Mon, 10 Jun 2024 10:26:08 +0000
Message-ID: <318756.patch.7001620fe992@nixpkgs.nixlore.dev>
In-Reply-To: <318756@nixpkgs.nixlore.dev>
References: <318756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318756/commits/7001620fe99251c4703b2b6516a734fb7e0c2fb3
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2024-34459.

Changes:
https://discourse.gnome.org/t/libxml2-2-11-8-released/20961
---
 pkgs/development/libraries/libxml2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index a99c363d4170..cf5542b61936 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -34,7 +34,7 @@ in
 let
 libxml = stdenv.mkDerivation rec {
   pname = "libxml2";
-  version = "2.11.7";
+  version = "2.11.8";
 
   outputs = [ "bin" "dev" "out" "doc" ]
     ++ lib.optional pythonSupport "py"
@@ -43,7 +43,7 @@ libxml = stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/libxml2/${lib.versions.majorMinor version}/libxml2-${version}.tar.xz";
-    sha256 = "+ydyDiXq9Ff5T9PXGJvPJibG3M9CAVU7yIdNUONWAWI=";
+    hash = "sha256-U5Ya8XIbciRhgM2ES33a426o4eTie2g1Z5kKHueLAsE=";
   };
 
   strictDeps = true;
