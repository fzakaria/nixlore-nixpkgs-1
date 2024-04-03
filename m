From: "Nathan Ringo" <nathan@remexre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] [mplab-x] Puts XC16 into /opt
Date: Wed, 03 Apr 2024 18:30:24 +0000
Message-ID: <301317.patch.896532fa679e@nixpkgs.nixlore.dev>
In-Reply-To: <301317@nixpkgs.nixlore.dev>
References: <301317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301317/commits/896532fa679e60e6ad8b8f8b082d4cd13fc429ce
X-GitHub-Login: nyadiia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/mplab-x/wrapper.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/mplab-x/wrapper.nix b/pkgs/applications/editors/mplab-x/wrapper.nix
index f3e411dd2644..5cbbf95fc373 100644
--- a/pkgs/applications/editors/mplab-x/wrapper.nix
+++ b/pkgs/applications/editors/mplab-x/wrapper.nix
@@ -11,13 +11,7 @@ let
 
   stage2 = writeShellApplication {
     name = "mplab_ide-wrapper";
-    runtimeInputs = [
-      execline
-      fuse-overlayfs
-      rsync
-
-      microchip-xc16
-    ];
+    runtimeInputs = [ execline fuse-overlayfs rsync ];
     text = ''
       # Make the rt directory, isolated from the host filesystem.
       rt="$XDG_RUNTIME_DIR/mplab-x"
@@ -25,11 +19,16 @@ let
       mount -t tmpfs mplab-x-wrapper "$rt"
 
       # Make and populate the overlay subdirectory.
-      mkdir -p "$rt/overlay/opt"
+      mkdir -p "$rt/overlay/opt/microchip"
       rsync -rlp ${fhsEnv.fhsenv}/             "$rt/overlay/"
       rsync -rlp ${mplab-x-unwrapped}/etc/     "$rt/overlay/etc/"
-      ln -s ${mplab-x-unwrapped}/opt/microchip "$rt/overlay/opt/microchip"
       ln -s "$HOME"                            "$rt/overlay/root"
+      for f in ${mplab-x-unwrapped}/opt/microchip/*; do
+        ln -s "$f" "$rt/overlay/opt/microchip/"
+      done
+
+      mkdir "$rt/overlay/opt/microchip/xc16"
+      ln -s ${microchip-xc16} "$rt/overlay/opt/microchip/xc16/v${microchip-xc16.version}"
 
       # Make and mount (with FUSE) the newroot subdirectory.
       mkdir "$rt/newroot"
