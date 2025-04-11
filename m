From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] drawterm: Refactor to introduce withWayland option
Date: Fri, 11 Apr 2025 19:40:48 +0000
Message-ID: <397996.patch.aabb4c5b4167@nixpkgs.nixlore.dev>
In-Reply-To: <397996@nixpkgs.nixlore.dev>
References: <397996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397996/commits/aabb4c5b41675c35796f88cafb0c823e707b1252
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawterm/package.nix | 102 +++++++++++++--------------
 pkgs/top-level/all-packages.nix      |   4 +-
 2 files changed, 52 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/dr/drawterm/package.nix b/pkgs/by-name/dr/drawterm/package.nix
index 98cf0ea56751..cce9fef8ec3f 100644
--- a/pkgs/by-name/dr/drawterm/package.nix
+++ b/pkgs/by-name/dr/drawterm/package.nix
@@ -15,10 +15,12 @@
   libxkbcommon,
   wlr-protocols,
   pulseaudio,
-  config,
   nixosTests,
+  withWayland ? false,
 }:
-
+let
+  withXorg = !(withWayland || stdenv.hostPlatform.isDarwin);
+in
 stdenv.mkDerivation {
   pname = "drawterm";
   version = "0-unstable-2025-03-18";
@@ -33,57 +35,55 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
   strictDeps = true;
   nativeBuildInputs =
-    [ installShellFiles ]
-    ++ {
-      linux = [
-        pkg-config
-        wayland-scanner
-      ];
-      unix = [ makeWrapper ];
-      osx-cocoa = [ ];
-    }
-    ."${config}" or (throw "unsupported CONF");
+    [
+      installShellFiles
+      makeWrapper
+    ]
+    ++ lib.optionals withWayland [
+      pkg-config
+      wayland-scanner
+    ];
 
   buildInputs =
-    {
-      linux = [
-        pipewire
-        wayland
-        wayland-protocols
-        libxkbcommon
-        wlr-protocols
-      ];
-      unix = [
-        xorg.libX11
-        xorg.libXt
-      ];
-      osx-cocoa = [ apple-sdk_13 ];
-    }
-    ."${config}" or (throw "unsupported CONF");
+    lib.optionals withWayland [
+      pipewire
+      wayland
+      wayland-protocols
+      libxkbcommon
+      wlr-protocols
+    ]
+    ++ lib.optionals withXorg [
+      xorg.libX11
+      xorg.libXt
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_13;
 
-  makeFlags = [ "CONF=${config}" ] ++ lib.optional (config == "osx-cocoa") "CC=clang";
+  makeFlags =
+    lib.optional withWayland "CONF=linux"
+    ++ lib.optional (!(withWayland || stdenv.hostPlatform.isDarwin)) "CONF=unix"
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "CONF=osx-cocoa"
+      "CC=clang"
+    ];
 
   installPhase =
-    {
-      linux = ''
-        install -Dm755 -t $out/bin/ drawterm
-      '';
-      unix = ''
-        # wrapping the oss output with pulse seems to be the easiest
-        mv drawterm drawterm.bin
-        install -Dm755 -t $out/bin/ drawterm.bin
-        makeWrapper ${pulseaudio}/bin/padsp $out/bin/drawterm --add-flags $out/bin/drawterm.bin
-      '';
-      osx-cocoa = ''
-        mkdir -p $out/{Applications,bin}
-        mv gui-cocoa/drawterm.app $out/Applications/
-        mv drawterm $out/Applications/drawterm.app/
-        ln -s $out/Applications/drawterm.app/drawterm $out/bin/
-      '';
-    }
-    ."${config}" or (throw "unsupported CONF")
-    + ''
+    ''
       installManPage drawterm.1
+    ''
+    + lib.optionalString withWayland ''
+      install -Dm755 -t $out/bin/ drawterm
+    ''
+    + lib.optionalString (!(withWayland || stdenv.hostPlatform.isDarwin)) ''
+      # wrapping the oss output with pulse seems to be the easiest
+      mv drawterm drawterm.bin
+      install -Dm755 -t $out/bin/ drawterm.bin
+      makeWrapper ${pulseaudio}/bin/padsp $out/bin/drawterm --add-flags $out/bin/drawterm.bin
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/{Applications,bin}
+      mv gui-cocoa/drawterm.app $out/Applications/
+      mv drawterm $out/Applications/drawterm.app/
+      ln -s $out/Applications/drawterm.app/drawterm $out/bin/
     '';
 
   passthru = {
@@ -91,12 +91,12 @@ stdenv.mkDerivation {
     tests = nixosTests.drawterm;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Connect to Plan 9 CPU servers from other operating systems";
     homepage = "https://drawterm.9front.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ moody ];
-    platforms = platforms.linux ++ platforms.darwin;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moody ];
+    platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "drawterm";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 515377109edf..f669b57cf0dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14129,9 +14129,7 @@ with pkgs;
     buildServerGui = false;
   };
 
-  drawterm = callPackage ../by-name/dr/drawterm/package.nix { config = "unix"; };
-  drawterm-wayland = callPackage ../by-name/dr/drawterm/package.nix { config = "linux"; };
-  drawterm-cocoa = callPackage ../by-name/dr/drawterm/package.nix { config = "osx-cocoa"; };
+  drawterm-wayland = callPackage ../by-name/dr/drawterm/package.nix { withWayland = true; };
 
   droopy = python3Packages.callPackage ../applications/networking/droopy { };
 
