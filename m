From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] libnvidia-container: don't vendor nvidia-modprobe
Date: Fri, 20 Dec 2024 15:49:56 +0000
Message-ID: <366855.patch.487998d73a0e@nixpkgs.nixlore.dev>
In-Reply-To: <366855@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855/commits/487998d73a0e7bb6f290ba248d2b9686ca223df0
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvidia-container/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index 6e691e14bc8f..7f8e75e6ac9a 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -14,15 +14,14 @@
   replaceVars,
   go,
   applyPatches,
+  nvidia-modprobe,
 }:
 let
   modprobeVersion = "550.54.14";
-  nvidia-modprobe = applyPatches {
-    src = fetchFromGitHub {
-      owner = "NVIDIA";
-      repo = "nvidia-modprobe";
-      rev = modprobeVersion;
-      sha256 = "sha256-iBRMkvOXacs/llTtvc/ZC5i/q9gc8lMuUHxMbu8A+Kg=";
+  patchedModprobe = applyPatches {
+    src = nvidia-modprobe.src.override {
+      version = modprobeVersion;
+      hash = "sha256-iBRMkvOXacs/llTtvc/ZC5i/q9gc8lMuUHxMbu8A+Kg=";
     };
     patches = [
       (replaceVars ./modprobe.patch {
@@ -71,7 +70,7 @@ stdenv.mkDerivation rec {
       versions.mk
 
     mkdir -p deps/src/nvidia-modprobe-${modprobeVersion}
-    cp -r ${nvidia-modprobe}/* deps/src/nvidia-modprobe-${modprobeVersion}
+    cp -r ${patchedModprobe}/* deps/src/nvidia-modprobe-${modprobeVersion}
     chmod -R u+w deps/src
     pushd deps/src
 
