From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] drawterm-cocoa: init at 0-unstable-2025-03-18
Date: Fri, 11 Apr 2025 19:40:46 +0000
Message-ID: <397996.patch.4265d646d354@nixpkgs.nixlore.dev>
In-Reply-To: <397996@nixpkgs.nixlore.dev>
References: <397996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397996/commits/4265d646d354daf57e1d04b780bcf028373a68e8
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/drawterm/default.nix | 14 +++++++++++---
 pkgs/top-level/all-packages.nix       |  1 +
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
index ef46917fbee3..98cf0ea56751 100644
--- a/pkgs/tools/admin/drawterm/default.nix
+++ b/pkgs/tools/admin/drawterm/default.nix
@@ -5,6 +5,7 @@
   unstableGitUpdater,
   installShellFiles,
   makeWrapper,
+  apple-sdk_13,
   xorg,
   pkg-config,
   wayland-scanner,
@@ -39,6 +40,7 @@ stdenv.mkDerivation {
         wayland-scanner
       ];
       unix = [ makeWrapper ];
+      osx-cocoa = [ ];
     }
     ."${config}" or (throw "unsupported CONF");
 
@@ -55,11 +57,11 @@ stdenv.mkDerivation {
         xorg.libX11
         xorg.libXt
       ];
+      osx-cocoa = [ apple-sdk_13 ];
     }
     ."${config}" or (throw "unsupported CONF");
 
-  # TODO: macos
-  makeFlags = [ "CONF=${config}" ];
+  makeFlags = [ "CONF=${config}" ] ++ lib.optional (config == "osx-cocoa") "CC=clang";
 
   installPhase =
     {
@@ -72,6 +74,12 @@ stdenv.mkDerivation {
         install -Dm755 -t $out/bin/ drawterm.bin
         makeWrapper ${pulseaudio}/bin/padsp $out/bin/drawterm --add-flags $out/bin/drawterm.bin
       '';
+      osx-cocoa = ''
+        mkdir -p $out/{Applications,bin}
+        mv gui-cocoa/drawterm.app $out/Applications/
+        mv drawterm $out/Applications/drawterm.app/
+        ln -s $out/Applications/drawterm.app/drawterm $out/bin/
+      '';
     }
     ."${config}" or (throw "unsupported CONF")
     + ''
@@ -88,7 +96,7 @@ stdenv.mkDerivation {
     homepage = "https://drawterm.9front.org/";
     license = licenses.mit;
     maintainers = with maintainers; [ moody ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "drawterm";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ed4554f61ac..1f1415a39d75 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14131,6 +14131,7 @@ with pkgs;
 
   drawterm = callPackage ../tools/admin/drawterm { config = "unix"; };
   drawterm-wayland = callPackage ../tools/admin/drawterm { config = "linux"; };
+  drawterm-cocoa = callPackage ../tools/admin/drawterm { config = "osx-cocoa"; };
 
   droopy = python3Packages.callPackage ../applications/networking/droopy { };
 
