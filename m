From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] libnvidia-container: use applyPatches
Date: Fri, 20 Dec 2024 15:49:52 +0000
Message-ID: <366855.patch.e602d6fd6e2f@nixpkgs.nixlore.dev>
In-Reply-To: <366855@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855/commits/e602d6fd6e2f0026bb97429ff2f238d692ccef91
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libnvidia-container/package.nix        | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index 61b03e7d9c28..137dbf90c501 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -10,22 +10,25 @@
   rpcsvc-proto,
   libtirpc,
   makeWrapper,
-  substituteAll,
   removeReferencesTo,
   replaceVars,
   go,
+  applyPatches,
 }:
 let
   modprobeVersion = "550.54.14";
-  nvidia-modprobe = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "nvidia-modprobe";
-    rev = modprobeVersion;
-    sha256 = "sha256-iBRMkvOXacs/llTtvc/ZC5i/q9gc8lMuUHxMbu8A+Kg=";
-  };
-  modprobePatch = substituteAll {
-    src = ./modprobe.patch;
-    inherit modprobeVersion;
+  nvidia-modprobe = applyPatches {
+    src = fetchFromGitHub {
+      owner = "NVIDIA";
+      repo = "nvidia-modprobe";
+      rev = modprobeVersion;
+      sha256 = "sha256-iBRMkvOXacs/llTtvc/ZC5i/q9gc8lMuUHxMbu8A+Kg=";
+    };
+    patches = [
+      (replaceVars ./modprobe.patch {
+        inherit modprobeVersion;
+      })
+    ];
   };
 in
 stdenv.mkDerivation rec {
@@ -70,7 +73,6 @@ stdenv.mkDerivation rec {
     chmod -R u+w deps/src
     pushd deps/src
 
-    patch -p0 < ${modprobePatch}
     touch nvidia-modprobe-${modprobeVersion}/.download_stamp
     popd
 
@@ -146,6 +148,9 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = platforms.linux;
     mainProgram = "nvidia-container-cli";
-    maintainers = with maintainers; [ cpcloud msanft ];
+    maintainers = with maintainers; [
+      cpcloud
+      msanft
+    ];
   };
 }
