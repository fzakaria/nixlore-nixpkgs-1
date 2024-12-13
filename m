From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libftdi1: remove unneeded postFixup
Date: Fri, 13 Dec 2024 06:44:12 +0000
Message-ID: <364816.patch.7f276b96efc3@nixpkgs.nixlore.dev>
In-Reply-To: <364816@nixpkgs.nixlore.dev>
References: <364816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364816/commits/7f276b96efc32d26313c8bd23000e920234661a7
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

substituteInPlace doesn't match anything as files contain correct paths
---
 pkgs/development/libraries/libftdi/1.x.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/libraries/libftdi/1.x.nix b/pkgs/development/libraries/libftdi/1.x.nix
index d09ee1ff9ebe..89f3a991e9a3 100644
--- a/pkgs/development/libraries/libftdi/1.x.nix
+++ b/pkgs/development/libraries/libftdi/1.x.nix
@@ -70,14 +70,6 @@ stdenv.mkDerivation rec {
     cp -r doc/html "$out/share/doc/libftdi1/"
   '';
 
-  postFixup = optionalString cppSupport ''
-    # This gets misassigned to the C++ version's path for some reason
-    for fileToFix in $out/{bin/libftdi1-config,lib/pkgconfig/libftdi1.pc}; do
-      substituteInPlace $fileToFix \
-        --replace "$out/include/libftdipp1" "$out/include/libftdi1"
-    done
-  '';
-
   meta = with lib; {
     description = "Library to talk to FTDI chips using libusb";
     homepage = "https://www.intra2net.com/en/developer/libftdi/";
