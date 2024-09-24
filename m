From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bluez: isolate Python
Date: Tue, 24 Sep 2024 01:08:00 +0000
Message-ID: <344094.patch.b349177e9999@nixpkgs.nixlore.dev>
In-Reply-To: <344094@nixpkgs.nixlore.dev>
References: <344094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344094/commits/b349177e9999b42090d6eb5ef4976fcf1a822671
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluez/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 9a2444237019..e27c9b3c8fe2 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -22,8 +22,10 @@
   udev,
   # Boolean flags
   installTests ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    withPython
+    && lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  withPython ? true,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,16 +63,19 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     json_c
     libical
-    python3Packages.python
     readline
     udev
+  ] ++ lib.optionals withPython [
+    python3Packages.python
   ];
 
   nativeBuildInputs = [
     docutils
     pkg-config
-    python3Packages.pygments
+  ] ++ lib.optionals installTests [
     python3Packages.wrapPython
+  ] ++ lib.optionals withPython [
+    python3Packages.pygments
   ];
 
   outputs =
