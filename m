From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipit: fix build on gcc14
Date: Sun, 29 Dec 2024 10:33:32 +0000
Message-ID: <369068.patch.297d9f1ccf87@nixpkgs.nixlore.dev>
In-Reply-To: <369068@nixpkgs.nixlore.dev>
References: <369068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369068/commits/297d9f1ccf87c3dddfd85bf867a51f226dde6344
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipit/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/cl/clipit/package.nix b/pkgs/by-name/cl/clipit/package.nix
index c19ae440579d..b6c1f97d5e65 100644
--- a/pkgs/by-name/cl/clipit/package.nix
+++ b/pkgs/by-name/cl/clipit/package.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchpatch,
   lib,
   stdenv,
   autoreconfHook,
@@ -27,16 +28,30 @@ stdenv.mkDerivation rec {
     intltoolize --copy --force --automake
   '';
 
+  patches = [
+    # Fixes for GCC14
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/clipit/-/raw/d4bafc28fcb445d1940cdfede6c70142cf3162f5/debian/patches/incompatible-pointer-types.patch";
+      hash = "sha256-STI1fpnoPdEqu1embQcUlTG712HPbJ+LPm930P13Ixo=";
+    })
+    (fetchpatch {
+      url = "https://salsa.debian.org/debian/clipit/-/raw/656d0814030c13437b10d40ee75615d0e8cd873e/debian/patches/missing-prototypes.patch";
+      hash = "sha256-UD183IjV5BprPHQK9bhmUBKfUYgqEZ9M1cRE+AmhAPA=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     wrapGAppsHook3
     autoreconfHook
     intltool
   ];
+
   configureFlags = [
     "--with-gtk3"
     "--enable-appindicator=yes"
   ];
+
   buildInputs = [
     gtk3
     libayatana-appindicator
