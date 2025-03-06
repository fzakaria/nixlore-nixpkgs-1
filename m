From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libvmaf: Fix build for FreeBSD
Date: Thu, 06 Mar 2025 06:13:20 +0000
Message-ID: <387505.patch.cc5629f83e17@nixpkgs.nixlore.dev>
In-Reply-To: <387505@nixpkgs.nixlore.dev>
References: <387505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387505/commits/cc5629f83e17c6c1846d252d80ce9790c9690ecc
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvmaf/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libvmaf/package.nix b/pkgs/by-name/li/libvmaf/package.nix
index 00ee04515b5c..eea42c1c5730 100644
--- a/pkgs/by-name/li/libvmaf/package.nix
+++ b/pkgs/by-name/li/libvmaf/package.nix
@@ -31,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
     xxd
   ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
+    substituteInPlace meson.build --replace-fail '_XOPEN_SOURCE=600' '_XOPEN_SOURCE=700'
+  '';
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
+    NIX_CFLAGS_COMPILE = "-D__BSD_VISIBLE=1";
+  };
+
   mesonFlags = [ "-Denable_avx512=true" ];
 
   outputs = [
