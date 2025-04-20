From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] darwinX11AndOpenGL: drop unused files
Date: Sun, 20 Apr 2025 22:21:03 +0000
Message-ID: <400406.patch.77dd36eb07e2@nixpkgs.nixlore.dev>
In-Reply-To: <400406@nixpkgs.nixlore.dev>
References: <400406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400406/commits/77dd36eb07e26fbb27369cfd38075e4b9a5b2b9e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were orphaned in 5ea8497933da0dbee5fa5a31c97843e2c6baac17,
all the way back in 2014.
---
 .../darwin/native-x11-and-opengl/default.nix       | 14 --------------
 1 file changed, 14 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/native-x11-and-opengl/default.nix

diff --git a/pkgs/os-specific/darwin/native-x11-and-opengl/default.nix b/pkgs/os-specific/darwin/native-x11-and-opengl/default.nix
deleted file mode 100644
index fa3d4284e597..000000000000
--- a/pkgs/os-specific/darwin/native-x11-and-opengl/default.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ stdenv, writeScript }:
-
-stdenv.mkDerivation rec {
-  name = "darwin-native-x11-and-opengl";
-
-  builder = writeScript "${name}-builder.sh" ''
-    /bin/mkdir -p $out
-    /bin/mkdir $out/lib
-    /bin/ln -sv /usr/X11/lib/{*.dylib,X11,xorg} $out/lib
-    /bin/mkdir $out/lib/pkgconfig
-    /bin/ln -sv /usr/X11/lib/pkgconfig/{x*.pc,gl*.pc} $out/lib/pkgconfig
-    /bin/ln -sv /usr/X11/{bin,include,share} $out/
-  '';
-}
