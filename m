From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] organicmaps: 2024.09.08-7 -> 2024.11.12-7
Date: Mon, 02 Dec 2024 17:23:07 +0000
Message-ID: <361157.patch.248fc06dbcd6@nixpkgs.nixlore.dev>
In-Reply-To: <361157@nixpkgs.nixlore.dev>
References: <361157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361157/commits/248fc06dbcd6fa47203bb1526800598c1159c176
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73945d013599d5508c52319b0ee5de176e901a14)
---
 pkgs/applications/misc/organicmaps/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index b81f09e1c301..cd15b6b96f3b 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -25,18 +25,18 @@ let
   world_feed_integration_tests_data = fetchFromGitHub {
     owner = "organicmaps";
     repo = "world_feed_integration_tests_data";
-    rev = "3b66e59eaae85ebc583ce20baa3bdf27811349c4";
-    hash = "sha256-wOZKqwYxJLllyxCr44rAcropKhohLUIVCtsR5tz9TRw=";
+    rev = "30ecb0b3fe694a582edfacc2a7425b6f01f9fec6";
+    hash = "sha256-1FF658OhKg8a5kKX/7TVmsxZ9amimn4lB6bX9i7pnI4=";
   };
 in stdenv.mkDerivation rec {
   pname = "organicmaps";
-  version = "2024.09.08-7";
+  version = "2024.11.12-7";
 
   src = fetchFromGitHub {
     owner = "organicmaps";
     repo = "organicmaps";
     rev = "${version}-android";
-    hash = "sha256-X1dmk1IBjqM2AUVkvSDNZyVtV5Ens9ninZvMvsRc334=";
+    hash = "sha256-uA0KB9HGI0hXoD5YVOfWg3WblpGvWhgpnCVHWfLkrhs=";
     fetchSubmodules = true;
   };
 
@@ -51,7 +51,7 @@ in stdenv.mkDerivation rec {
     patchShebangs 3party/boost/tools/build/src/engine/build.sh
 
     # Prefetch test data, or the build system will try to fetch it with git.
-    ln -s ${world_feed_integration_tests_data} data/world_feed_integration_tests_data
+    ln -s ${world_feed_integration_tests_data} data/test_data/world_feed_integration_tests_data
   '';
 
   nativeBuildInputs = [
