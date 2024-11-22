From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstroke: fix build with gcc14
Date: Fri, 22 Nov 2024 13:41:26 +0000
Message-ID: <358142.patch.ea103a02af2b@nixpkgs.nixlore.dev>
In-Reply-To: <358142@nixpkgs.nixlore.dev>
References: <358142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358142/commits/ea103a02af2bdd57a9ee4e54fd4d83ee15bd0578
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stroke.c:267:5: error: implicit declaration of function 'strcpy'

fix by including `string.h`. code seems abandoned but is still used by a
handful of packages.
---
 pkgs/by-name/li/libstroke/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libstroke/package.nix b/pkgs/by-name/li/libstroke/package.nix
index 2231adbf80cc..d3f44a038105 100644
--- a/pkgs/by-name/li/libstroke/package.nix
+++ b/pkgs/by-name/li/libstroke/package.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
     sha256 = "0bbpqzsqh9zrc6cg62f6vp1p4dzvv37blsd0gdlzdskgwvyzba8d";
   };
 
+  postPatch = ''
+    sed -i 1i'#include <string.h>' libstroke/stroke.c
+  '';
+
   nativeBuildInputs = [ automake autoconf ];
   buildInputs = [ libX11 ];
 
