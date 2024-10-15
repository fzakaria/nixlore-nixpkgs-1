From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] alsa-firmware: fix riscv64-linux build
Date: Tue, 15 Oct 2024 09:46:45 +0000
Message-ID: <348746.patch.0d0f2c8a55a0@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746/commits/0d0f2c8a55a069a2d1d8da06bc508809bf7f1e3e
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-firmware/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alsa-firmware/package.nix b/pkgs/by-name/al/alsa-firmware/package.nix
index 8f6316667928..2bf35a11a63c 100644
--- a/pkgs/by-name/al/alsa-firmware/package.nix
+++ b/pkgs/by-name/al/alsa-firmware/package.nix
@@ -29,7 +29,9 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--with-hotplug-dir=$(out)/lib/firmware" ];
 
   depsBuildBuild = lib.optional (
-    stdenv.buildPlatform != stdenv.hostPlatform || stdenv.hostPlatform.isAarch64
+    stdenv.buildPlatform != stdenv.hostPlatform
+    || stdenv.hostPlatform.isAarch64
+    || stdenv.hostPlatform.isRiscV64
   ) buildPackages.stdenv.cc;
 
   dontStrip = true;
