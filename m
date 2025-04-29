From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsmartcontrol: 1.1.4 -> 2.0.2
Date: Tue, 29 Apr 2025 13:28:40 +0000
Message-ID: <402821.patch.8251ed86d1a3@nixpkgs.nixlore.dev>
In-Reply-To: <402821@nixpkgs.nixlore.dev>
References: <402821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402821/commits/8251ed86d1a3ed5fb4a98ecc691ff9b60e3e2485
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsmartcontrol/package.nix | 35 +++++++++++------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/gs/gsmartcontrol/package.nix b/pkgs/by-name/gs/gsmartcontrol/package.nix
index 36f616d94cc1..27bff9bb23b3 100644
--- a/pkgs/by-name/gs/gsmartcontrol/package.nix
+++ b/pkgs/by-name/gs/gsmartcontrol/package.nix
@@ -1,10 +1,9 @@
 {
-  fetchurl,
   lib,
   stdenv,
+  fetchFromGitHub,
   smartmontools,
-  autoreconfHook,
-  gettext,
+  cmake,
   gtkmm3,
   pkg-config,
   wrapGAppsHook3,
@@ -12,29 +11,28 @@
   adwaita-icon-theme,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gsmartcontrol";
-  version = "1.1.4";
+  version = "2.0.2";
 
-  src = fetchurl {
-    url = "https://github.com/ashaduri/gsmartcontrol/releases/download/v${version}/gsmartcontrol-${version}.tar.bz2";
-    sha256 = "sha256-/ECfK4qEzEC7ED1sgkAbnUwBgtWjsiPJOVnHrWYZGEc=";
+  src = fetchFromGitHub {
+    owner = "ashaduri";
+    repo = "gsmartcontrol";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eLzwFZ1PYqijFTxos9Osf7A2v4C8toM+TGV4/bU82NE=";
   };
 
-  patches = [
-    ./fix-paths.patch
-  ];
-
   postPatch = ''
-    substituteInPlace data/org.gsmartcontrol.policy --replace "/usr/sbin" $out/bin
+    substituteInPlace data/gsmartcontrol.in.desktop \
+      --replace-fail "@CMAKE_INSTALL_FULL_BINDIR@/" ""
   '';
 
   nativeBuildInputs = [
-    autoreconfHook
-    gettext
+    cmake
     pkg-config
     wrapGAppsHook3
   ];
+
   buildInputs = [
     gtkmm3
     pcre-cpp
@@ -60,9 +58,10 @@ stdenv.mkDerivation rec {
       It allows you to inspect the drive's SMART data to determine its health,
       as well as run various tests on it.
     '';
-    homepage = "https://gsmartcontrol.shaduri.dev/";
+    homepage = "https://gsmartcontrol.shaduri.dev";
+    mainProgram = "gsmartcontrol";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ qknight ];
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.linux;
   };
-}
+})
