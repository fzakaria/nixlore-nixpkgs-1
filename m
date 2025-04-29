From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-firmware: fix loongarch64-linux build
Date: Tue, 29 Apr 2025 09:20:08 +0000
Message-ID: <402778.patch.f113a61f4dc1@nixpkgs.nixlore.dev>
In-Reply-To: <402778@nixpkgs.nixlore.dev>
References: <402778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402778/commits/f113a61f4dc1e5903882ddf310b5bd93024350ef
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-firmware/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alsa-firmware/package.nix b/pkgs/by-name/al/alsa-firmware/package.nix
index 2bf35a11a63c..af5cae0fb1f4 100644
--- a/pkgs/by-name/al/alsa-firmware/package.nix
+++ b/pkgs/by-name/al/alsa-firmware/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
   depsBuildBuild = lib.optional (
     stdenv.buildPlatform != stdenv.hostPlatform
     || stdenv.hostPlatform.isAarch64
+    || stdenv.hostPlatform.isLoongArch64
     || stdenv.hostPlatform.isRiscV64
   ) buildPackages.stdenv.cc;
 
