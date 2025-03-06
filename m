From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portaudio: fix build for FreeBSD
Date: Thu, 06 Mar 2025 09:29:29 +0000
Message-ID: <387546.patch.baf7e00bab38@nixpkgs.nixlore.dev>
In-Reply-To: <387546@nixpkgs.nixlore.dev>
References: <387546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387546/commits/baf7e00bab385c44eb0c7f4871f24b98a2ca0544
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/portaudio/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
index 99b1f8154cd3..00098602e013 100644
--- a/pkgs/development/libraries/portaudio/default.nix
+++ b/pkgs/development/libraries/portaudio/default.nix
@@ -22,9 +22,12 @@ stdenv.mkDerivation rec {
     pkg-config
     which
   ];
-  buildInputs = [
-    libjack2
-  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform alsa-lib) [ alsa-lib ];
+  buildInputs =
+    [
+      libjack2
+    ]
+    # Enabling alsa causes linux-only sources to be built
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
 
   configureFlags = [
     "--disable-mac-universal"
@@ -50,7 +53,7 @@ stdenv.mkDerivation rec {
     ''
       make install
     ''
-    + lib.optionalString (lib.meta.availableOn stdenv.hostPlatform alsa-lib) ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
       # fixup .pc file to find alsa library
       sed -i "s|-lasound|-L${alsa-lib.out}/lib -lasound|" "$out/lib/pkgconfig/"*.pc
     ''
