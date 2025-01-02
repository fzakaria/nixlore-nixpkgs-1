From: "Korrat" <korrat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfishsound: fix build with gcc14
Date: Thu, 02 Jan 2025 15:50:31 +0000
Message-ID: <370288.patch.fdd1a8c1e02a@nixpkgs.nixlore.dev>
In-Reply-To: <370288@nixpkgs.nixlore.dev>
References: <370288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370288/commits/fdd1a8c1e02a2e9784ff73979c9e881e784578d9
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In gcc 14, the default compiler in stdenv, -Wincompatible-pointer-types
is enabled by default. This causes a build failure for libfishsound.

This patch adds a patch to libfishsound to fix the declaration of two
callbacks.
---
 .../li/libfishsound/fix-callbacks.patch       | 20 +++++++++++++++++++
 pkgs/by-name/li/libfishsound/package.nix      |  4 ++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/li/libfishsound/fix-callbacks.patch

diff --git a/pkgs/by-name/li/libfishsound/fix-callbacks.patch b/pkgs/by-name/li/libfishsound/fix-callbacks.patch
new file mode 100644
index 000000000000..992efcf23ec8
--- /dev/null
+++ b/pkgs/by-name/li/libfishsound/fix-callbacks.patch
@@ -0,0 +1,20 @@
+--- a/src/libfishsound/flac.c
++++ b/src/libfishsound/flac.c
+@@ -106,7 +106,7 @@ fs_flac_command (FishSound * fsound, int command, void * data, int datasize)
+ #if FS_DECODE
+ static FLAC__StreamDecoderReadStatus
+ fs_flac_read_callback(const FLAC__StreamDecoder *decoder,
+-                      FLAC__byte buffer[], unsigned int *bytes,
++                      FLAC__byte buffer[], size_t *bytes,
+                       void *client_data)
+ {
+   FishSound* fsound = (FishSound*)client_data;
+@@ -346,7 +346,7 @@ dec_err:
+ #if FS_ENCODE
+ static FLAC__StreamEncoderWriteStatus
+ fs_flac_enc_write_callback(const FLAC__StreamEncoder *encoder,
+-                           const FLAC__byte buffer[], unsigned bytes,
++                           const FLAC__byte buffer[], size_t bytes,
+                            unsigned samples, unsigned current_frame,
+                            void *client_data)
+ {
diff --git a/pkgs/by-name/li/libfishsound/package.nix b/pkgs/by-name/li/libfishsound/package.nix
index 0c5ea9c4c023..63b0838b4b01 100644
--- a/pkgs/by-name/li/libfishsound/package.nix
+++ b/pkgs/by-name/li/libfishsound/package.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
     sha256 = "1iz7mn6hw2wg8ljaw74f4g2zdj68ib88x4vjxxg3gjgc5z75f2rf";
   };
 
+  patches = [
+    ./fix-callbacks.patch
+  ];
+
   propagatedBuildInputs = [
     libvorbis
     speex
