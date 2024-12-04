From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hwinfo: split lib from bin output
Date: Wed, 04 Dec 2024 18:49:47 +0000
Message-ID: <361839.patch.430d5cab6a8d@nixpkgs.nixlore.dev>
In-Reply-To: <361839@nixpkgs.nixlore.dev>
References: <361839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361839/commits/430d5cab6a8dbce08c675c14ad52fe0a7af48b48
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bin currently depends on perl, which is a big dependency for
`nixos-facter`

(cherry picked from commit 58e0732fb33cdf8215f77740ccd16ae117259aae)
---
 pkgs/by-name/hw/hwinfo/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index cfb940d66cd1..15a20ebd10a8 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -69,6 +69,13 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs src/ids/convert_hd
   '';
 
+  outputs = [
+    "bin"
+    "dev"
+    "lib"
+    "out"
+  ];
+
   # The pci/usb ids in hwinfo are ancient. We can get a more up-to-date list simply by copying from systemd
   preBuild = ''
     # since we don't have .git, we cannot run this.
@@ -94,6 +101,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   installFlags = [ "DESTDIR=$(out)" ];
 
+  enableParallelBuilding = false; # broken parallel dependencies
+
+  postInstall = ''
+    moveToOutput bin "$bin"
+    moveToOutput lib "$lib"
+  '';
+
   passthru = {
     tests = {
       version = testers.testVersion { package = finalAttrs.finalPackage; };
