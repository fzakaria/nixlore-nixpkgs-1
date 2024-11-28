From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binwalk: fix `checkPhase` on Darwin
Date: Thu, 28 Nov 2024 22:56:11 +0000
Message-ID: <360001.patch.393d40b4d2a1@nixpkgs.nixlore.dev>
In-Reply-To: <360001@nixpkgs.nixlore.dev>
References: <360001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360001/commits/393d40b4d2a150177bcc8987b2d3c5bedc292473
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binwalk/package.nix | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
index bc94436bd1bd..dbbed1d7d712 100644
--- a/pkgs/by-name/bi/binwalk/package.nix
+++ b/pkgs/by-name/bi/binwalk/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   fontconfig,
   bzip2,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -30,12 +31,27 @@ rustPlatform.buildRustPackage rec {
   ];
 
   # skip broken tests
-  checkFlags = [
-    "--skip=binwalk::Binwalk"
-    "--skip=binwalk::Binwalk::analyze"
-    "--skip=binwalk::Binwalk::extract"
-    "--skip=binwalk::Binwalk::scan"
-  ];
+  checkFlags =
+    [
+      "--skip=binwalk::Binwalk"
+      "--skip=binwalk::Binwalk::scan"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "--skip=binwalk::Binwalk::analyze"
+      "--skip=binwalk::Binwalk::extract"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "--skip=extractors::common::Chroot::append_to_file"
+      "--skip=extractors::common::Chroot::carve_file"
+      "--skip=extractors::common::Chroot::create_block_device"
+      "--skip=extractors::common::Chroot::create_character_device"
+      "--skip=extractors::common::Chroot::create_directory"
+      "--skip=extractors::common::Chroot::create_fifo"
+      "--skip=extractors::common::Chroot::create_file"
+      "--skip=extractors::common::Chroot::create_socket"
+      "--skip=extractors::common::Chroot::create_symlink"
+      "--skip=extractors::common::Chroot::make_executable"
+    ];
 
   meta = {
     description = "Firmware Analysis Tool";
