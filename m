From: "Benson Chu" <dev@mail.pestctrl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyglet: add load_library case for harfbuzz library
Date: Sun, 15 Jun 2025 18:24:10 +0000
Message-ID: <417028.patch.a74f39da1e70@nixpkgs.nixlore.dev>
In-Reply-To: <417028@nixpkgs.nixlore.dev>
References: <417028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417028/commits/a74f39da1e70636241f92dec3dafe91367939607
X-GitHub-Login: pestctrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from pyglet 2.1.4, pyglet can now interface with the harfbuzz
library. Add case in load_library to find the correct library.
---
 pkgs/development/python-modules/pyglet/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 57456fc256cd..5491f4941941 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -17,6 +17,7 @@
   ffmpeg-full,
   openal,
   libpulseaudio,
+  harfbuzz,
   mesa,
 }:
 
@@ -78,6 +79,8 @@ buildPythonPackage rec {
                   path = '${xorg.libXinerama}/lib/libXinerama${ext}'
               elif name == 'Xxf86vm':
                   path = '${xorg.libXxf86vm}/lib/libXxf86vm${ext}'
+              elif name == 'harfbuzz':
+                  path = '${harfbuzz}/lib/libharfbuzz${ext}'
               if path is not None:
                   return ctypes.cdll.LoadLibrary(path)
           raise Exception("Could not load library {}".format(names))
