From: "SomeoneSerge" <else+nixpkgs@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudaPackages.nsight_systems: fix rmPatterns
Date: Tue, 12 Nov 2024 16:59:18 +0000
Message-ID: <355470.patch.1adb3c491512@nixpkgs.nixlore.dev>
In-Reply-To: <355470@nixpkgs.nixlore.dev>
References: <355470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355470/commits/1adb3c49151228c5cc78afed6c9caa11ac16055f
X-GitHub-Login: Teofil98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quotation prevented the deletion of the vendored libssl, leading to runtime errors
---
 pkgs/development/cuda-modules/cuda/overrides.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 8b02a9dc0db3..646703e372c7 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -288,6 +288,7 @@ filterAndCreateOverrides {
       cudaOlder,
       gst_all_1,
       lib,
+      libssh,
       nss,
       numactl,
       pulseaudio,
@@ -315,7 +316,9 @@ filterAndCreateOverrides {
       # https://github.com/ConnorBaker/cuda-redist-find-features/issues/11
       env.rmPatterns = toString [
         "nsight-systems/*/*/lib{arrow,jpeg}*"
-        "nsight-systems/*/*/lib{ssl,ssh,crypto}*"
+        "nsight-systems/*/*/libssl*"
+        "nsight-systems/*/*/libssh*"
+        "nsight-systems/*/*/libcrypto*"
         "nsight-systems/*/*/libboost*"
         "nsight-systems/*/*/libexec"
         "nsight-systems/*/*/libQt*"
@@ -328,7 +331,7 @@ filterAndCreateOverrides {
         prevAttrs.postPatch or ""
         + ''
           for path in $rmPatterns; do
-            rm -r "$path"
+            rm -r $path
           done
         ''
         + ''
@@ -353,6 +356,7 @@ filterAndCreateOverrides {
         xorg.libXdamage
         xorg.libXrandr
         xorg.libXtst
+        libssh
       ];
 
       brokenConditions = prevAttrs.brokenConditions // {
