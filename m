From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/30] feat: Remove ch{own,mod} and unneeded makeWrapper code comment
Date: Mon, 30 Jun 2025 15:14:47 +0000
Message-ID: <421273.patch.bc7011f92eee@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/bc7011f92eee8987695f3789d1866c9990ef23c8
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index 35e346116605..1b9aca51a1c8 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -180,7 +180,6 @@ stdenv.mkDerivation rec {
       ;
       # lib node_modules package.json \
       # plugins \
-    chmod --recursive a+rX,go-w "$out/opt/$pname"
 
     install --verbose -D --mode 444 \
       ./resources/app/resources/icons/WindowIcon/512-512.png \
@@ -203,16 +202,6 @@ stdenv.mkDerivation rec {
       $out/opt/$pname/theia-ide{,-electron-app} \
       ;
 
-    # Fix chrome-sandbox permissions
-    chown --verbose root "$out/opt/$pname/chrome-sandbox"
-    chmod --verbose 4755 "$out/opt/$pname/chrome-sandbox"
-
-    # Executable wrapper
-    # makeWrapper '${electron}/bin/electron' "$out/bin/$pname" \
-    #   --add-flags "$out/share/lib/$pname/resources/app.asar" \
-    #   --inherit-argv0
-    #   # --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-
     runHook postInstall
   '';
 
