From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixiecore: 2020-03-25 -> 0-unstable-2024-05-31 + add myself as maintainer
Date: Sat, 01 Feb 2025 11:02:08 +0000
Message-ID: <378513.patch.76c02f4898e0@nixpkgs.nixlore.dev>
In-Reply-To: <378513@nixpkgs.nixlore.dev>
References: <378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378513/commits/76c02f4898e010e9189a5d394a0a86ce31a21a10
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
---
 pkgs/by-name/pi/pixiecore/package.nix | 49 ++++++++++++++++++++++++---
 1 file changed, 44 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pi/pixiecore/package.nix b/pkgs/by-name/pi/pixiecore/package.nix
index f449bdb8d276..80d1a95bc6cd 100644
--- a/pkgs/by-name/pi/pixiecore/package.nix
+++ b/pkgs/by-name/pi/pixiecore/package.nix
@@ -2,31 +2,70 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  xz,
+  ipxe,
+  stdenv,
+  perl,
+  go-bindata,
+  fetchpatch,
 }:
 
+let
+  rebuildIpxe = stdenv.system == "x86_64-linux";
+in
 buildGoModule rec {
   pname = "pixiecore";
-  version = "2020-03-25";
-  rev = "68743c67a60c18c06cd21fd75143e3e069ca3cfc";
+  version = "0-unstable-2024-05-31";
+  rev = "2ed7bd30206a51bae786b02d9a5b8156fdcc8870";
 
   src = fetchFromGitHub {
     owner = "danderson";
     repo = "netboot";
     inherit rev;
-    hash = "sha256-SoD871PaL5/oabKeHFE2TLTTj/CFS4dfggjMN3qlupE=";
+    hash = "sha256-pG4nzzJRWI1rAHS5kBcefNi0ee0/a3jwE+RmR4Dj8jo=";
   };
 
-  vendorHash = "sha256-hytMhf7fz4XiRJH7MnGLmNH+iIzPDz9/rRJBPp2pwyI=";
+  vendorHash = "sha256-3cVGDAZWhmZ1byvjoRodSWMNHCpNujDOAVQKHNntHR8=";
+
+  patches = [
+    # part of https://github.com/danderson/netboot/pull/144
+    # Also backed up in https://github.com/danderson/netboot/compare/main...Mic92:netboot:upgrade-go-mod-117?expand=1
+    (fetchpatch {
+      url = "https://github.com/danderson/netboot/commit/c999a6ca573c973e760c8df531b4c970c21f3d05.patch";
+      sha256 = "sha256-pRWcBz24cqqajLvJffugB/T6lKGVtvOG4ch3vyzDDQQ=";
+    })
+  ];
 
   doCheck = false;
 
+  # De-vendor ipxe, only on x86_64-linux for now.
+  # In future we can do this also for more systems, if we do cross-compilation.
+  buildInputs = lib.optionals rebuildIpxe [ xz ];
+  nativeBuildInputs = lib.optionals rebuildIpxe [
+    perl
+    go-bindata
+  ];
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
+  preBuild = lib.optionalString rebuildIpxe ''
+    # don't run in our go-modules phase but only in the normal build phase
+    if echo $NIX_CFLAGS_COMPILE | grep -q xz; then
+      rm -rf ./third_party/ipxe
+      cp -r ${ipxe.src} ./third_party/ipxe
+      chmod -R u+w ./third_party/ipxe
+      make update-ipxe -j$NIX_BUILD_CORES
+    fi
+  '';
+
   subPackages = [ "cmd/pixiecore" ];
 
   meta = {
     description = "Tool to manage network booting of machines";
     homepage = "https://github.com/danderson/netboot/tree/master/pixiecore";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bbigras ];
+    maintainers = with lib.maintainers; [
+      bbigras
+      mic92
+    ];
     mainProgram = "pixiecore";
   };
 }
