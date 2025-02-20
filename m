From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] organicmaps: use finalAttrs pattern
Date: Thu, 20 Feb 2025 16:34:31 +0000
Message-ID: <383694.patch.1bc7dd2e7285@nixpkgs.nixlore.dev>
In-Reply-To: <383694@nixpkgs.nixlore.dev>
References: <383694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383694/commits/1bc7dd2e728504010eeee71b421cb32062c5091c
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/organicmaps/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index 8637a0c7bf62..e21bf0641f8a 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -28,14 +28,14 @@ let
     rev = "30ecb0b3fe694a582edfacc2a7425b6f01f9fec6";
     hash = "sha256-1FF658OhKg8a5kKX/7TVmsxZ9amimn4lB6bX9i7pnI4=";
   };
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation (finalAttrs: {
   pname = "organicmaps";
   version = "2025.02.17-3";
 
   src = fetchFromGitHub {
     owner = "organicmaps";
     repo = "organicmaps";
-    tag = "${version}-android";
+    tag = "${finalAttrs.version}-android";
     hash = "sha256-9IDj+vkwSHsqX6Fe7siZV/RAxC242+4hDhXLjwc0tpg=";
     fetchSubmodules = true;
   };
@@ -45,7 +45,7 @@ in stdenv.mkDerivation rec {
     echo "exit 0" > tools/unix/check_cert.sh
 
     # crude fix for https://github.com/organicmaps/organicmaps/issues/1862
-    echo "echo ${lib.replaceStrings ["." "-"] ["" ""] version}" > tools/unix/version.sh
+    echo "echo ${lib.replaceStrings ["." "-"] ["" ""] finalAttrs.version}" > tools/unix/version.sh
 
     # TODO use system boost instead, see https://github.com/organicmaps/organicmaps/issues/5345
     patchShebangs 3party/boost/tools/build/src/engine/build.sh
@@ -99,4 +99,4 @@ in stdenv.mkDerivation rec {
     platforms = platforms.all;
     mainProgram = "OMaps";
   };
-}
+})
