From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] feat: Write installPhase related to $out/bin/
Date: Mon, 30 Jun 2025 15:14:48 +0000
Message-ID: <421273.patch.e13fb9cb44e1@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/e13fb9cb44e1fc18cd5d31dffad6eab3b5d78a11
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index 1b9aca51a1c8..e5afa8290925 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -193,13 +193,17 @@ stdenv.mkDerivation rec {
       LICENSE* \
       ;
 
-    makeWrapper '${electron}/bin/electron' "$out/opt/$pname/theia-ide" \
-      --add-flags "$out/usr/lib/$pname/resources/app/" \
+    makeWrapper '${electron}/bin/electron' "$out/bin/theia-ide" \
+      --add-flags "$out/opt/$pname/resources/app/" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default ELECTRON_RUN_AS_NODE 1 \
+      --set-default ELECTRON_NO_ASAR 1 \
+      --inherit-argv0 \
       ;
 
-    install --verbose -D --mode 755 \
+    ln --verbose --symbolic \
       --target-directory $out/bin/ \
-      $out/opt/$pname/theia-ide{,-electron-app} \
+      $out/opt/$pname/theia-ide-electron-app{,.bin} \
       ;
 
     runHook postInstall
