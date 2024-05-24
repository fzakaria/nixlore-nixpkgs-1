From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: remove kvm requirement when exporting image if fromImageName is not set.
Date: Fri, 24 May 2024 13:18:04 +0000
Message-ID: <314288.patch.ba5ebb6fa32d@nixpkgs.nixlore.dev>
In-Reply-To: <314288@nixpkgs.nixlore.dev>
References: <314288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314288/commits/ba5ebb6fa32d5997c92947a466f5c8f66c09126f
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 1d1989d27fbb..bf045dc81a00 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -27,6 +27,7 @@
 , substituteAll
 , symlinkJoin
 , tarsum
+, undocker
 , util-linux
 , vmTools
 , writeClosure
@@ -339,7 +340,7 @@ rec {
         '');
 
   exportImage = { name ? fromImage.name, fromImage, fromImageName ? null, fromImageTag ? null, diskSize ? 1024 }:
-    runWithOverlay {
+    if (fromImageName != null || fromImageTag != null) then runWithOverlay {
       inherit name fromImage fromImageName fromImageTag diskSize;
 
       postMount = ''
@@ -352,7 +353,10 @@ rec {
         rm -rf $out
         mv layer.tar $out
       '';
-    };
+    }
+    else runCommand ''exportImage'' {} ''
+      ${undocker}/bin/undocker ${fromImage} $out
+    '';
 
   # Create an executable shell script which has the coreutils in its
   # PATH. Since root scripts are executed in a blank environment, even
