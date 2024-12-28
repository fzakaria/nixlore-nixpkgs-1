From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixman: fix build on armv7
Date: Sat, 28 Dec 2024 11:53:23 +0000
Message-ID: <368798.patch.af2be6465f77@nixpkgs.nixlore.dev>
In-Reply-To: <368798@nixpkgs.nixlore.dev>
References: <368798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368798/commits/af2be6465f77b12ccc6d828dfb348ac766fc8b6b
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:
../pixman/pixman-arm-simd-asm.h:849: error: garbage following instruction -- `bne 03f'

	man.txt
---
 pkgs/by-name/pi/pixman/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pi/pixman/package.nix b/pkgs/by-name/pi/pixman/package.nix
index a78fafad9275..dcf1fad292eb 100644
--- a/pkgs/by-name/pi/pixman/package.nix
+++ b/pkgs/by-name/pi/pixman/package.nix
@@ -56,6 +56,11 @@ stdenv.mkDerivation (finalAttrs: {
   # architectures and requires used to disable them:
   #   https://gitlab.freedesktop.org/pixman/pixman/-/issues/88
   mesonAutoFeatures = "auto";
+  # fix armv7 build
+  mesonFlags = lib.optionals stdenv.hostPlatform.isAarch32 [
+    "-Darm-simd=disabled"
+    "-Dneon=disabled"
+  ];
 
   preConfigure = ''
     # https://gitlab.freedesktop.org/pixman/pixman/-/issues/62
