From: "WxNzEMof" <143541718+WxNzEMof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: add useFUSEOverlayFS
Date: Wed, 24 Jul 2024 16:31:57 +0000
Message-ID: <329696.patch.e7266f17f156@nixpkgs.nixlore.dev>
In-Reply-To: <329696@nixpkgs.nixlore.dev>
References: <329696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329696/commits/e7266f17f15648aa6d4ae6d352dd97271fc52b1a
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In some cases, the Linux kernel native overlay filesystem bugs out
with a "page allocation failure".  Add an option to allow using the
FUSE version of OverlayFS, as a workaround.
---
 .../images/dockertools.section.md             | 23 ++++++++++++
 nixos/tests/docker-tools.nix                  |  5 +++
 pkgs/build-support/docker/default.nix         | 36 ++++++++++++++-----
 pkgs/build-support/docker/examples.nix        |  8 +++++
 4 files changed, 63 insertions(+), 9 deletions(-)

diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index 60342a9d0edc..727ed47ee241 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -153,6 +153,18 @@ Similarly, if you encounter errors similar to `Error_Protocol ("certificate has
 
   _Default value:_ 512.
 
+`useFUSEOverlayFS` (Boolean; _optional_)
+
+: Controls whether the FUSE version of OverlayFS is used to run the script specified in `runAsRoot`.
+  This attribute is ignored if `runAsRoot` or `fromImage` are `null`.
+  It can be set to `true` to work around an error such as the following when building the image:
+
+  ```
+  mount: /tmp/disk/mnt: wrong fs type, bad option, bad superblock on overlay, missing codepage or helper program, or other error.
+  ```
+
+  _Default value:_ false.
+
 `created` (String; _optional_)
 
 : Specifies the time of creation of the generated image.
@@ -977,6 +989,17 @@ Because of this, using this function requires the `kvm` device to be available,
 
   _Default value:_ 1024.
 
+`useFUSEOverlayFS` (Boolean; _optional_)
+
+: Controls whether the FUSE version of OverlayFS is used when exporting the image.
+  It can be set to `true` to work around an error such as the following:
+
+  ```
+  mount: /tmp/disk/mnt: wrong fs type, bad option, bad superblock on overlay, missing codepage or helper program, or other error.
+  ```
+
+  _Default value:_ false.
+
 `name` (String; _optional_)
 
 : The name used for the output in the Nix store path.
diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 8c315ee731ea..cfbdd51c5d96 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -644,5 +644,10 @@ in {
             "${examples.nix-layered} | docker load",
             "docker run --rm ${examples.nix-layered.imageName} nix-store -q --references /bin/bash"
         )
+
+    with subtest("Ensure runAsRoot works with useFUSEOverlayFS"):
+        docker.succeed(
+            "docker load --input='${examples.useFUSEOverlayFS}'"
+        )
   '';
 })
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 3c580fafe974..3c07f331acd0 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -10,9 +10,11 @@
 , fakeNss
 , fakeroot
 , file
+, fuse-overlayfs
 , go
 , jq
 , jshon
+, kmod
 , lib
 , makeWrapper
 , moreutils
@@ -244,6 +246,7 @@ rec {
     , preMount ? ""
     , postMount ? ""
     , postUmount ? ""
+    , useFUSEOverlayFS ? false
     }:
       vmTools.runInLinuxVM (
         runCommand name
@@ -253,10 +256,9 @@ rec {
               fullName = "docker-run-disk";
               destination = "./image";
             };
-            inherit fromImage fromImageName fromImageTag;
+            inherit fromImage fromImageName fromImageTag useFUSEOverlayFS;
             memSize = buildVMMemorySize;
-
-            nativeBuildInputs = [ util-linux e2fsprogs jshon rsync jq ];
+            nativeBuildInputs = [ util-linux e2fsprogs jshon rsync jq fuse-overlayfs kmod ];
           } ''
           mkdir disk
           mkfs /dev/${vmTools.hd}
@@ -322,7 +324,12 @@ rec {
           ''}
 
           if [ -n "$lowerdir" ]; then
-            mount -t overlay overlay -olowerdir=$lowerdir,workdir=work,upperdir=layer mnt
+            if [ -n "$useFUSEOverlayFS" ]; then
+              modprobe fuse
+              fuse-overlayfs -o lowerdir=$lowerdir,workdir=work,upperdir=layer mnt
+            else
+              mount -t overlay overlay -olowerdir=$lowerdir,workdir=work,upperdir=layer mnt
+            fi
           else
             mount --bind layer mnt
           fi
@@ -344,9 +351,16 @@ rec {
           ${postUmount}
         '');
 
-  exportImage = { name ? fromImage.name, fromImage, fromImageName ? null, fromImageTag ? null, diskSize ? 1024 }:
+  exportImage = {
+    name ? fromImage.name,
+    fromImage,
+    fromImageName ? null,
+    fromImageTag ? null,
+    diskSize ? 1024,
+    useFUSEOverlayFS ? false,
+  }:
     runWithOverlay {
-      inherit name fromImage fromImageName fromImageTag diskSize;
+      inherit name fromImage fromImageName fromImageTag diskSize useFUSEOverlayFS;
 
       postMount = ''
         echo "Packing raw image..."
@@ -456,6 +470,8 @@ rec {
       diskSize ? 1024
     , # How much memory to allocate for the temporary virtual machine.
       buildVMMemorySize ? 512
+    , # Whether to use FUSE overlays instead of native Linux overlays.
+      useFUSEOverlayFS ? false
     , # Commands (bash) to run on the layer; these do not require sudo.
       extraCommands ? ""
     }:
@@ -467,7 +483,7 @@ rec {
     runWithOverlay {
       name = "docker-layer-${name}";
 
-      inherit fromImage fromImageName fromImageTag diskSize buildVMMemorySize;
+      inherit fromImage fromImageName fromImageTag diskSize buildVMMemorySize useFUSEOverlayFS;
 
       preMount = lib.optionalString (copyToRoot != null && copyToRoot != [ ]) ''
         echo "Adding contents..."
@@ -580,7 +596,8 @@ rec {
     , includeNixDB ? false
     , # Deprecated.
       contents ? null
-    ,
+    , # Whether to use FUSE overlays instead of native Linux overlays.
+      useFUSEOverlayFS ? false
     }:
 
     let
@@ -633,7 +650,8 @@ rec {
           mkRootLayer {
             name = baseName;
             inherit baseJson fromImage fromImageName fromImageTag
-              keepContentsDirlinks runAsRoot diskSize buildVMMemorySize;
+              keepContentsDirlinks runAsRoot diskSize buildVMMemorySize
+              useFUSEOverlayFS;
             extraCommands = extraCommandsWithDB;
             copyToRoot = rootContents;
           };
diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index 8717259cd189..af9321d3dfa3 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -913,4 +913,12 @@ rec {
     };
   };
 
+  useFUSEOverlayFS = buildImage {
+    name = "useFUSEOverlayFS";
+    tag = "latest";
+    runAsRoot = "touch /example-file";
+    fromImage = bash;
+    useFUSEOverlayFS = true;
+  };
+
 }
