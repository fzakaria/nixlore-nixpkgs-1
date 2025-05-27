From: "Emily Strunz" <estrunz5@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cider-3: use absolute paths in .desktop file
Date: Tue, 27 May 2025 22:01:43 +0000
Message-ID: <411545.patch.88e2c00daff0@nixpkgs.nixlore.dev>
In-Reply-To: <411545@nixpkgs.nixlore.dev>
References: <411545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411545/commits/88e2c00daff01518d0fc3e279f69f6b9b59be79e
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cider-3/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ci/cider-3/package.nix b/pkgs/by-name/ci/cider-3/package.nix
index 44765acea04e..c28be572a4e4 100644
--- a/pkgs/by-name/ci/cider-3/package.nix
+++ b/pkgs/by-name/ci/cider-3/package.nix
@@ -1,4 +1,5 @@
 { appimageTools
+, dbus
 , lib
 , stdenv
 , stdenvNoCC
@@ -43,11 +44,12 @@ mkCider rec {
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
         --add-flags "--no-sandbox --disable-gpu-sandbox" # Cider 2 does not start up properly without these from my preliminary testing
 
-        install -Dm444 ${contents}/Cider.desktop $out/share/applications/${pname}.desktop
-        substituteInPlace $out/share/applications/${pname}.desktop \
-          --replace-warn 'Exec=Cider' 'Exec=${pname}'
-        install -Dm444 ${contents}/usr/share/icons/hicolor/256x256/cider.png \
-                      $out/share/icons/hicolor/256x256/apps/cider.png
+      install -Dm444 ${contents}/Cider.desktop $out/share/applications/${pname}.desktop
+      substituteInPlace $out/share/applications/${pname}.desktop \
+        --replace-warn 'Exec=Cider' 'Exec='$out'/bin/${pname}' \
+        --replace-warn 'Exec=dbus-send' 'Exec=${lib.getExe' dbus "dbus-send"}'
+      install -Dm444 ${contents}/usr/share/icons/hicolor/256x256/cider.png \
+                    $out/share/icons/hicolor/256x256/apps/cider.png
     '';
 
   installPhase =
