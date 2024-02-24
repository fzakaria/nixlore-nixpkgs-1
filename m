From: "Naxdy" <naxdy@polskalemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentoonz: 1.5.0 -> 1.7.1
Date: Sat, 24 Feb 2024 15:36:15 +0000
Message-ID: <291177.patch.f96aa0d22f12@nixpkgs.nixlore.dev>
In-Reply-To: <291177@nixpkgs.nixlore.dev>
References: <291177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291177/commits/f96aa0d22f1259dd82afe94ede5ed7fa370c8fa7
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/opentoonz/default.nix | 1 +
 pkgs/applications/graphics/opentoonz/source.nix  | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/opentoonz/default.nix b/pkgs/applications/graphics/opentoonz/default.nix
index 1214d868d5c8..fd1366811d57 100644
--- a/pkgs/applications/graphics/opentoonz/default.nix
+++ b/pkgs/applications/graphics/opentoonz/default.nix
@@ -39,6 +39,7 @@ in stdenv.mkDerivation rec {
     "-DCMAKE_SKIP_BUILD_RPATH=ON"
     "-DTIFF_INCLUDE_DIR=${libtiff.dev}/include"
     "-DTIFF_LIBRARY=${libtiff.out}/lib/libtiff.so"
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
   ];
 
   postInstall = ''
diff --git a/pkgs/applications/graphics/opentoonz/source.nix b/pkgs/applications/graphics/opentoonz/source.nix
index 2864dcf36088..9225412821b1 100644
--- a/pkgs/applications/graphics/opentoonz/source.nix
+++ b/pkgs/applications/graphics/opentoonz/source.nix
@@ -1,10 +1,10 @@
 # opentoonz's source archive contains both opentoonz's source and a modified
 # version of libtiff that opentoonz requires.
 
-{ fetchFromGitHub, }: rec {
+{ fetchFromGitHub }: rec {
   versions = {
     opentoonz = "1.7.1";
-    libtiff = "4.0.3";  # The version in thirdparty/tiff-*
+    libtiff = "4.0.3"; # The version in thirdparty/tiff-*
   };
 
   src = fetchFromGitHub {
