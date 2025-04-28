From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libnvidia-container: 1.17.2 -> 1.17.6
Date: Mon, 28 Apr 2025 09:42:50 +0000
Message-ID: <402488.patch.d2ef92017467@nixpkgs.nixlore.dev>
In-Reply-To: <402488@nixpkgs.nixlore.dev>
References: <402488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402488/commits/d2ef92017467fd293fa13e66ae5edddedca19159
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/li/libnvidia-container/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index f3d4764bed74..fcec4fa35bad 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -12,14 +12,11 @@
   makeWrapper,
   removeReferencesTo,
   replaceVars,
-  go_1_23,
   applyPatches,
   nvidia-modprobe,
+  go,
 }:
 let
-  # https://github.com/NVIDIA/libnvidia-container/pull/297
-  go = go_1_23;
-
   modprobeVersion = "550.54.14";
   patchedModprobe = applyPatches {
     src = nvidia-modprobe.src.override {
@@ -35,13 +32,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "libnvidia-container";
-  version = "1.17.2";
+  version = "1.17.6";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "libnvidia-container";
     rev = "v${version}";
-    hash = "sha256-JmJKvAOEPyjVx2Frd0tAMBjnAUTMpMh1KBt6wr5RRmk=";
+    hash = "sha256-kveP0Px9Fds7pS39aW+cqg2jtiQCMN2zG4GTGRqRrc0=";
   };
 
   patches = [
