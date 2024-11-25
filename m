From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeorion: 0.5.0.1 -> 0.5.0.1-unstable-2024-07-28
Date: Mon, 25 Nov 2024 12:16:05 +0000
Message-ID: <358976.patch.f4e154f7acce@nixpkgs.nixlore.dev>
In-Reply-To: <358976@nixpkgs.nixlore.dev>
References: <358976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358976/commits/f4e154f7acce25d22487032a4a1aeca41fe43e83
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes fixes for GCC 14 and Boost 1.86. This is the
HEAD of their stable 0.5 release maintenance branch;
they haven’t cut a tag from it, but it consists
of six simple commits on top of the current version:
<https://github.com/freeorion/freeorion/compare/v0.5.0.1...dc3d6a4f01aa78229c419fa17b4e383f73b024e2>.
---
 pkgs/by-name/fr/freeorion/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fr/freeorion/package.nix b/pkgs/by-name/fr/freeorion/package.nix
index 5798c61d8000..fd0f2dcf5ba3 100644
--- a/pkgs/by-name/fr/freeorion/package.nix
+++ b/pkgs/by-name/fr/freeorion/package.nix
@@ -5,7 +5,7 @@
 , doxygen
 , graphviz
 , makeWrapper
-, boost179
+, boost
 , SDL2
 , python3
 , freetype
@@ -24,17 +24,19 @@
 
 stdenv.mkDerivation rec {
   pname = "freeorion";
-  version = "0.5.0.1";
+  version = "0.5.0.1-unstable-2024-07-28";
 
   src = fetchFromGitHub {
     owner = "freeorion";
     repo = "freeorion";
-    rev = "v${version}";
-    sha256 = "sha256-VvTq6TcLc5BMvRTjVsZ2HA9ug3WAqFuTHIoFQ/9/zWc=";
+    # Current `release-0.5` commit to pick up Boost and GCC 14 fixes
+    # until another release is cut.
+    rev = "dc3d6a4f01aa78229c419fa17b4e383f73b024e2";
+    hash = "sha256-9yPk77YeYkGMJqrlDYRTUMDKMWpxUXhVCnHhomiUc/A=";
   };
 
   buildInputs = [
-    (boost179.override { enablePython = true; python = python3; })
+    (boost.override { enablePython = true; python = python3; })
     (python3.withPackages (p: with p; [ pycodestyle ]))
     SDL2
     freetype
