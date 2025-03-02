From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] simgear: 2020.3.19 -> 2024.1.1
Date: Sun, 02 Mar 2025 08:44:37 +0000
Message-ID: <386331.patch.9f17717b7fbd@nixpkgs.nixlore.dev>
In-Reply-To: <386331@nixpkgs.nixlore.dev>
References: <386331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386331/commits/9f17717b7fbda91c4d046e256da7513932dfc04a
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simgear/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 232f5b31eeda..04b1651841dc 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   plib,
   libglut,
   xorgproto,
@@ -27,16 +27,17 @@
   curl,
 }:
 let
-  version = "2020.3.19";
-  shortVersion = builtins.substring 0 6 version;
+  version = "2024.1.1";
 in
 stdenv.mkDerivation rec {
   pname = "simgear";
   inherit version;
 
-  src = fetchurl {
-    url = "mirror://sourceforge/flightgear/release-${shortVersion}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-O5N8W5RCJHjl15EUvc1seOQ6Cm/7qXVEqG1EHD+ejDo=";
+  src = fetchFromGitLab {
+    owner = "flightgear";
+    repo = "simgear";
+    tag = "v${version}";
+    hash = "sha256-hOA/q/cTsqRy82rTAXRxyHBDdw93TW9UL+K5Jq5b/08=";
   };
 
   nativeBuildInputs = [ cmake ];
