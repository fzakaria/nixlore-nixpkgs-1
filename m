From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: Support mounting images with more than 16 layers
Date: Sun, 23 Mar 2025 15:44:54 +0000
Message-ID: <392422.patch.627bc0785735@nixpkgs.nixlore.dev>
In-Reply-To: <392422@nixpkgs.nixlore.dev>
References: <392422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392422/commits/627bc078573523ee08dbd04e9444d26b664448ac
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #392421
---
 pkgs/build-support/docker/default.nix | 29 ++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 2e569c15885e..542dfd7757ce 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -297,7 +297,7 @@ rec {
           fi
 
           # Unpack all of the parent layers into the image.
-          lowerdir=""
+          lowerdirs=()
           extractionID=0
           for layerTar in $(cat layer-list); do
             echo "Unpacking layer $layerTar"
@@ -310,7 +310,7 @@ rec {
             find image/$extractionID/layer -name ".wh.*" -exec bash -c 'name="$(basename {}|sed "s/^.wh.//")"; mknod "$(dirname {})/$name" c 0 0; rm {}' \;
 
             # Get the next lower directory and continue the loop.
-            lowerdir=image/$extractionID/layer''${lowerdir:+:}$lowerdir
+            lowerdirs=( "image/$extractionID/layer"  "''${lowerdirs[@]}" )
           done
 
           mkdir work
@@ -323,11 +323,25 @@ rec {
             ${preMount}
           ''}
 
-          if [ -n "$lowerdir" ]; then
-            mount -t overlay overlay -olowerdir=$lowerdir,workdir=work,upperdir=layer mnt
-          else
-            mount --bind layer mnt
-          fi
+          mountDirs() {
+            local IFS=:
+            declare -g layerNum
+            if [ "$#" -eq 0 ]; then
+              mount --bind layer mnt
+              return
+            elif [ "$#" -lt 16 ]; then
+              mount -t overlay overlay -olowerdir="$*",workdir=work,upperdir=layer mnt
+              return
+            fi
+
+            # tough case: we have too many layers to mount at once; recurse
+            : layerNum=''${layerNum:=0}
+            mkdir -p "work$layerNum" "layer$layerNum" "mnt$layerNum" || return
+            mount -t overlay overlay -o "lowerdir=''${*:1:16},workdir=work$layerNum,upperdir=layer$layerNum" "mnt$layerNum" || return
+            mountDirs "mnt$layerNum" "''${@:17}"
+          }
+
+          mountDirs "''${lowerdirs[@]}"
 
           ${lib.optionalString (postMount != "") ''
             # Execute post-mount steps
@@ -352,6 +366,7 @@ rec {
 
       postMount = ''
         echo "Packing raw image..."
+        mkdir -p -- "$out"
         tar -C mnt --hard-dereference --sort=name --mtime="@$SOURCE_DATE_EPOCH" -cf $out/layer.tar .
       '';
 
