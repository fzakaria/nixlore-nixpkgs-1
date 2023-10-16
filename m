From: =?utf-8?q?Niklas_F=C3=B6rster?= <135814375+secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] rshim-user-space: make bfb-install optional
Date: Mon, 16 Oct 2023 13:01:19 +0000
Message-ID: <261410.patch.271b097d2493@nixpkgs.nixlore.dev>
In-Reply-To: <261410@nixpkgs.nixlore.dev>
References: <261410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261410/commits/271b097d249399613fd9a3edfa6eb69e9db43023
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/rshim-user-space/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/rshim-user-space/default.nix b/pkgs/tools/misc/rshim-user-space/default.nix
index 4f1bc510dd80..25550f45c4fa 100644
--- a/pkgs/tools/misc/rshim-user-space/default.nix
+++ b/pkgs/tools/misc/rshim-user-space/default.nix
@@ -10,6 +10,7 @@
 , fuse
 , busybox
 , pv
+, withBfbInstall ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -27,15 +28,12 @@ stdenv.mkDerivation rec {
     autoconf
     automake
     pkg-config
-    makeBinaryWrapper
-  ];
+  ] ++ lib.optionals withBfbInstall [ makeBinaryWrapper ];
 
   buildInputs = [
     pciutils
     libusb1
     fuse
-    busybox
-    pv
   ];
 
   strictDeps = true;
@@ -45,10 +43,11 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p "$out"/bin
     cp -a src/rshim "$out"/bin/
+  '' + lib.optionalString withBfbInstall ''
     cp -a scripts/bfb-install "$out"/bin/
   '';
 
-  postFixup = ''
+  postFixup = lib.optionalString withBfbInstall ''
     wrapProgram $out/bin/bfb-install \
       --set PATH ${lib.makeBinPath [ busybox pv ]}
   '';
