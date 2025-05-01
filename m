From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fastfetch: add libsysprof-catpure for glib
Date: Thu, 01 May 2025 03:42:05 +0000
Message-ID: <403209.patch.7a73f4d5b1ef@nixpkgs.nixlore.dev>
In-Reply-To: <403209@nixpkgs.nixlore.dev>
References: <403209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403209/commits/7a73f4d5b1ef4060164f242d187206563e151eba
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
fastfetch> Perhaps you should add the directory containing
`sysprof-capture-4.pc'
fastfetch> to the PKG_CONFIG_PATH environment variable
---
 pkgs/by-name/fa/fastfetch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index 705125a3f3bb..c9ba8fdeb022 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -17,6 +17,7 @@
   libpulseaudio,
   libselinux,
   libsepol,
+  libsysprof-capture,
   libxcb,
   makeBinaryWrapper,
   moltenvk,
@@ -103,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
           dbus
           dconf
           glib
+          libsysprof-capture
         ]
         ++ lib.optionals audioSupport [
           libpulseaudio
