From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: fix build, add libebur128 for ReplayGain
Date: Sat, 19 Apr 2025 00:30:06 +0000
Message-ID: <399896.patch.5f30f61220fe@nixpkgs.nixlore.dev>
In-Reply-To: <399896@nixpkgs.nixlore.dev>
References: <399896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399896/commits/5f30f61220fea2a73390a642048522df8ec35b04
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index f4723504c5cf..e2341b74e49b 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -10,12 +10,14 @@
   kdsingleapplication,
   pipewire,
   taglib,
+  libebur128,
   libvgm,
   libsndfile,
   libarchive,
   libopenmpt,
   game-music-emu,
   SDL2,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     SDL2
     # input plugins
+    libebur128
     libvgm
     libsndfile
     libarchive
@@ -63,6 +66,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "INSTALL_FHS" true)
   ];
 
+  # Remove after next release
+  patches = [
+    (fetchpatch {
+      name = "qbrush.patch";
+      url = "https://github.com/fooyin/fooyin/commit/e44e08abb33f01fe85cc896170c55dbf732ffcc9.patch";
+      hash = "sha256-soDj/SFctxxsnkePv4dZgyDHYD2eshlEziILOZC4ddM=";
+    })
+  ];
+
   env.LANG = "C.UTF-8";
 
   meta = {
