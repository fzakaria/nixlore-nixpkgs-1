From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhdhomerun: add passthru.updateScript
Date: Sat, 30 Nov 2024 04:50:05 +0000
Message-ID: <360301.patch.42fd4f23bb53@nixpkgs.nixlore.dev>
In-Reply-To: <360301@nixpkgs.nixlore.dev>
References: <360301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360301/commits/42fd4f23bb532d3afcd5b0f1eb197b54a5056b43
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream no longer updates source on github [1] so this needs special
logic to poll the latest release.

[1]: https://github.com/Silicondust/libhdhomerun/issues/36

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
---
 pkgs/by-name/li/libhdhomerun/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libhdhomerun/package.nix b/pkgs/by-name/li/libhdhomerun/package.nix
index c35db9e46b43..ecc3ca0ee8b0 100644
--- a/pkgs/by-name/li/libhdhomerun/package.nix
+++ b/pkgs/by-name/li/libhdhomerun/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, writeScript }:
 
 # libhdhomerun requires UDP port 65001 to be open in order to detect and communicate with tuners.
 # If your firewall is enabled, make sure to have something like:
@@ -32,6 +32,18 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = writeScript "update-libhdhomerun" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p ripgrep curl common-updater-scripts
+
+    set -eu -o pipefail
+
+    version="$(curl -o /dev/null -v -L \
+      "http://download.silicondust.com/hdhomerun/libhdhomerun.tgz" 2>&1 | \
+       rg '> GET.*libhdhomerun_(.*).tgz.*' -or '$1')"
+    update-source-version libhdhomerun "$version"
+  '';
+
   meta = with lib; {
     description = "Implements the libhdhomerun protocol for use with Silicondust HDHomeRun TV tuners";
     mainProgram = "hdhomerun_config";
