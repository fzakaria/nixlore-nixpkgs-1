From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxkbcommon: make X11 support optional
Date: Thu, 14 Nov 2024 15:35:45 +0000
Message-ID: <355926.patch.6859441221df@nixpkgs.nixlore.dev>
In-Reply-To: <355926@nixpkgs.nixlore.dev>
References: <355926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355926/commits/6859441221df52122a22477737a16fe2852ee912
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxkbcommon_8/package.nix | 26 +++++++++++++---------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index 88e3830d150c..cea9832c0fba 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -14,6 +14,7 @@
   libX11,
   # To enable the "interactive-wayland" subcommand of xkbcli. This is the
   # wayland equivalent of `xev` on X11.
+  enableX11 ? true,
   xorg,
   withWaylandTools ? stdenv.hostPlatform.isLinux,
   wayland,
@@ -43,20 +44,23 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    bison
-    doxygen
-    xorg.xvfb
-  ] ++ lib.optional withWaylandTools wayland-scanner;
+  nativeBuildInputs =
+    [
+      meson
+      ninja
+      pkg-config
+      bison
+      doxygen
+      xorg.xvfb
+    ]
+    ++ lib.optionals enableX11 [ xorg.xvfb ]
+    ++ lib.optional withWaylandTools wayland-scanner;
   buildInputs =
     [
       xkeyboard_config
-      libxcb
       libxml2
     ]
+    ++ lib.optionals enableX11 [ libxcb ]
     ++ lib.optionals withWaylandTools [
       wayland
       wayland-protocols
@@ -69,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dx-locale-root=${libX11.out}/share/X11/locale"
     "-Denable-docs=true"
     "-Denable-wayland=${lib.boolToString withWaylandTools}"
+    (lib.mesonBool "enable-x11" enableX11)
   ];
 
   doCheck = true;
@@ -101,8 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = with platforms; unix;
     pkgConfigModules = [
       "xkbcommon"
-      "xkbcommon-x11"
       "xkbregistry"
-    ];
+    ] ++ lib.optional enableX11 "xkbcommon-x11";
   };
 })
