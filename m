From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ripes: devendor cereal, fixes build on darwin
Date: Mon, 24 Feb 2025 17:48:27 +0000
Message-ID: <384821.patch.46b44ca27054@nixpkgs.nixlore.dev>
In-Reply-To: <384821@nixpkgs.nixlore.dev>
References: <384821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384821/commits/46b44ca27054830b43312dba16cb5874533b087d
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripes/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ri/ripes/package.nix b/pkgs/by-name/ri/ripes/package.nix
index 0ba305535d10..fba559949bc7 100644
--- a/pkgs/by-name/ri/ripes/package.nix
+++ b/pkgs/by-name/ri/ripes/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   qt6,
+  cereal,
   cmake,
   python3,
   unstableGitUpdater,
@@ -22,6 +23,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-aNJTM/s4GNhWVXQxK1R/rIN/NmeKglibQZMh8ENjIzo=";
   };
 
+  postPatch = ''
+    rm -r external/VSRTL/external/cereal
+    substituteInPlace {src/serializers.h,src/io/iobase.h} \
+      --replace-fail "VSRTL/external/cereal/include/cereal/cereal.hpp" "cereal/cereal.hpp"
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -30,6 +37,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    cereal
     qt6.qtbase
     qt6.qtsvg
     qt6.qtcharts
