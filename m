From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nwjs: add NIXOS_OZONE_WL
Date: Sat, 21 Oct 2023 00:52:52 +0000
Message-ID: <262424.patch.b4c8a38c0fc6@nixpkgs.nixlore.dev>
In-Reply-To: <262424@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424/commits/b4c8a38c0fc6196ba9a0d8c27ec19f805cbafd7d
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/nwjs/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index cb230651e0b3..f88dc1f3f905 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -21,6 +21,7 @@
 , libuuid
 , libxcb
 , libxkbcommon
+, makeWrapper
 , mesa
 , nspr
 , nss
@@ -30,6 +31,7 @@
 , stdenv
 , systemd
 , udev
+, wrapGAppsHook
 , xorg
 }:
 
@@ -101,10 +103,20 @@ stdenv.mkDerivation {
       }."${flavor + bits}";
     };
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    (wrapGAppsHook.override { inherit makeWrapper; })
+  ];
+
   buildInputs = [ nwEnv ];
   appendRunpaths = map (pkg: (lib.getLib pkg) + "/lib") [ nwEnv stdenv.cc.libc stdenv.cc.cc ];
 
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+    )
+  '';
+
   installPhase = ''
       runHook preInstall
 
