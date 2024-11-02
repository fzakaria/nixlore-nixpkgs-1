From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bloom: drop
Date: Sat, 02 Nov 2024 15:57:55 +0000
Message-ID: <353156.patch.f2ae6d269e66@nixpkgs.nixlore.dev>
In-Reply-To: <353156@nixpkgs.nixlore.dev>
References: <353156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353156/commits/f2ae6d269e664a8bbd7aeeed1509726819db6870
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leaf package with no maintainers; no longer builds on Hydra; last
version was released over a year ago with no commit activity since then.

Seems to want very specific library versions, so future maintainers of
this package if it's re-added will have a tough time keeping it working
with Nixpkgs' fast-paced development workflow:
https://github.com/bloombloombloom/Bloom#building-bloom-from-source

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/development/tools/bloom/default.nix | 55 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 1 insertion(+), 57 deletions(-)
 delete mode 100644 pkgs/development/tools/bloom/default.nix

diff --git a/pkgs/development/tools/bloom/default.nix b/pkgs/development/tools/bloom/default.nix
deleted file mode 100644
index e870371c0ebe..000000000000
--- a/pkgs/development/tools/bloom/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, yaml-cpp
-, qtbase
-, qtsvg
-, wrapQtAppsHook
-, qttools
-, libusb1
-, php
-, hidapi
-, procps
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bloom";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "bloombloombloom";
-    repo = "Bloom";
-    rev = "v${version}";
-    hash = "sha256-ZZfclZwxsCgApUII79bJVyT5V/dF9jm7l8ynRWCh0UU=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    php
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    hidapi
-    libusb1
-    procps
-    qtbase
-    qtsvg
-    qttools
-    yaml-cpp
-  ];
-
-  postPatch = ''
-    sed -i 's|/usr|${placeholder "out"}|' cmake/Installing.cmake
-  '';
-
-  meta = {
-    description = "Debug interface for AVR-based embedded systems development on GNU/Linux";
-    homepage = "https://bloom.oscillate.io/";
-    license = lib.licenses.lgpl3Only;
-    maintainers = [ ];
-    mainProgram = "bloom";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a3a8d4ad7fbf..10368aee84e6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -145,6 +145,7 @@ mapAliases {
       (lib.optionalAttrs (args ? name) { pname = "blender-" + args.name; }); # Added 2023-10-30
   bless = throw "'bless' has been removed due to lack of maintenance upstream and depending on gtk2. Consider using 'imhex' or 'ghex' instead"; # Added 2024-09-15
   blockbench-electron = blockbench; # Added 2024-03-16
+  bloom = throw "'bloom' has been removed because it was unmaintained upstream."; # Added 2024-11-02
   bmap-tools = bmaptool; # Added 2024-08-05
   boost_process = throw "boost_process has been removed as it is included in regular boost"; # Added 2024-05-01
   bpb = throw "bpb has been removed as it is unmaintained and not compatible with recent Rust versions"; # Added 2024-04-30
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fce375d1b02d..c5727b5f521c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -341,8 +341,6 @@ with pkgs;
 
   blst = callPackage ../development/libraries/blst { };
 
-  bloom = qt6Packages.callPackage ../development/tools/bloom { };
-
   bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
 
   bodyclose = callPackage ../development/tools/bodyclose { };
