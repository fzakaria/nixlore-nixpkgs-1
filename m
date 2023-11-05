From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] slimserver: make unfree firmware disabled by default
Date: Sun, 05 Nov 2023 01:51:09 +0000
Message-ID: <265556.patch.02d2a3fbb869@nixpkgs.nixlore.dev>
In-Reply-To: <265556@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556/commits/02d2a3fbb869fc24d31a33026b4644de8af77c58
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
index 720c10d91249..4e42937a8972 100644
--- a/pkgs/servers/slimserver/default.nix
+++ b/pkgs/servers/slimserver/default.nix
@@ -10,6 +10,7 @@
 , stdenv
 , wavpack
 , zlib
+, enableUnfreeFirmware ? false
 }:
 
 let
@@ -32,6 +33,12 @@ perlPackages.buildPerlPackage rec {
 
   prePatch = ''
     rm -rf Bin
+
+    ${lib.optionalString (!enableUnfreeFirmware) ''
+      # remove unfree firmware
+      rm -rf Firmware
+    ''}
+
     touch Makefile.PL
   '';
 
@@ -49,9 +56,9 @@ perlPackages.buildPerlPackage rec {
   meta = with lib; {
     homepage = "https://github.com/Logitech/slimserver";
     description = "Server for Logitech Squeezebox players. This server is also called Logitech Media Server";
-    # the firmware is not under a free license!
+    # the firmware is not under a free license, but not included in the default package
     # https://github.com/Logitech/slimserver/blob/public/8.3/License.txt
-    license = licenses.unfree;
+    license = if enableUnfreeFirmware then licenses.unfree else licenses.gpl2Only;
     maintainers = with maintainers; [ adamcstephens jecaro ];
     platforms = platforms.unix;
   };
