From: "haruki7049" <tontonkirikiri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immersed: Fix runtime error with libgpg-error
Date: Sat, 19 Oct 2024 22:42:16 +0000
Message-ID: <349880.patch.cfac9c18427c@nixpkgs.nixlore.dev>
In-Reply-To: <349880@nixpkgs.nixlore.dev>
References: <349880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349880/commits/cfac9c18427ca5ea0cb1d5fcfb8335f361bf90c1
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed/linux.nix | 39 ++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
index 60d19900afc9..fb989ef291c3 100644
--- a/pkgs/by-name/im/immersed/linux.nix
+++ b/pkgs/by-name/im/immersed/linux.nix
@@ -3,7 +3,42 @@
 , src
 , meta
 , appimageTools
+, libgpg-error
 }:
-appimageTools.wrapType2 {
-  inherit pname version src meta;
+
+let
+  src' = appimageTools.extract {
+    inherit pname version;
+    src = src;
+
+    # Because of https://github.com/NixOS/nixpkgs/issues/267408
+    postExtract = ''
+      cp ${libgpg-error}/lib/* $out/usr/lib/
+    '';
+  };
+in
+
+appimageTools.wrapAppImage rec {
+  inherit pname version meta;
+  src = src';
+
+  extraPkgs = pkgs: with pkgs; [
+    libgpg-error
+    fontconfig
+    libGL
+    mesa
+    wayland
+    pipewire
+    fribidi
+    harfbuzz
+    freetype
+    libthai
+    e2fsprogs
+    zlib
+    libp11
+    xorg.libX11
+    xorg.libSM
+  ];
+
+  multiArch = true;
 }
