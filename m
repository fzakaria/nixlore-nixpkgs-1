From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] avfs: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:37:56 +0000
Message-ID: <601270.patch.8679527173a0@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270/commits/8679527173a0365b05f60220a994c6164133ea20
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avfs/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/av/avfs/package.nix b/pkgs/by-name/av/avfs/package.nix
index 2b8204f131d8..7eb0759051ff 100644
--- a/pkgs/by-name/av/avfs/package.nix
+++ b/pkgs/by-name/av/avfs/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   pkg-config,
   fuse3,
   xz,
@@ -16,9 +17,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-B81p1MDH7QgOgP8EDZgChkBa04pEP9xS3Dle/vEcRLE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of mountavfs, umountavfs and the extfs scripts
     fuse3
     xz
     zlib
@@ -34,6 +39,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin "--with-system-zlib";
 
+  # avfs-config runs on the build platform, so patch it before the fixup
+  # phase patches the other scripts for the host.
+  postInstall = ''
+    patchShebangs --build $out/bin/avfs-config
+  '';
+
   meta = {
     homepage = "https://avf.sourceforge.net/";
     description = "Virtual filesystem that allows browsing of compressed files";
