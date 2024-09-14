From: "Vasiliy Kuzmin" <vasilykuzmin22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Nextpnr: add himbaechel target
Date: Sat, 14 Sep 2024 18:07:43 +0000
Message-ID: <341890.patch.0384ba40d456@nixpkgs.nixlore.dev>
In-Reply-To: <341890@nixpkgs.nixlore.dev>
References: <341890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341890/commits/0384ba40d4562985ff7a729aa7bf823fd4481804
X-GitHub-Login: vasilykuzmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextpnr/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
index 9b00d388b578..33093e60f87f 100644
--- a/pkgs/by-name/ne/nextpnr/package.nix
+++ b/pkgs/by-name/ne/nextpnr/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags =
     [ "-DCURRENT_GIT_VERSION=${lib.substring 0 7 (lib.elemAt srcs 0).rev}"
-      "-DARCH=generic;ice40;ecp5;gowin"
+      "-DARCH=generic;ice40;ecp5;gowin;himbaechel"
       "-DBUILD_TESTS=ON"
       "-DICESTORM_INSTALL_PREFIX=${icestorm}"
       "-DTRELLIS_INSTALL_PREFIX=${trellis}"
@@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
       "-DUSE_OPENMP=ON"
       # warning: high RAM usage
       "-DSERIALIZE_CHIPDBS=OFF"
+      "-DHIMBAECHEL_GOWIN_DEVICES=all"
     ]
     ++ (lib.optional enableGui "-DBUILD_GUI=ON")
     ++ (lib.optional (enableGui && stdenv.isDarwin)
@@ -80,6 +81,7 @@ stdenv.mkDerivation rec {
     wrapQtApp $out/bin/nextpnr-ice40
     wrapQtApp $out/bin/nextpnr-ecp5
     wrapQtApp $out/bin/nextpnr-gowin
+    wrapQtApp $out/bin/nextpnr-himbaechel
   '';
 
   strictDeps = true;
