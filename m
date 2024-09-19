From: "Marley" <marleypowell9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update browser.nix
Date: Thu, 19 Sep 2024 08:28:32 +0000
Message-ID: <342987.patch.dd9eab85ce4b@nixpkgs.nixlore.dev>
In-Reply-To: <342987@nixpkgs.nixlore.dev>
References: <342987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342987/commits/dd9eab85ce4b39282864aeb128de31438dc38ecf
X-GitHub-Login: marleypowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/browser.nix             | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
index 2da6c1865220..c0112e76ad80 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
@@ -29,6 +29,7 @@
 , gdk-pixbuf
 , mesa
 , alsa-lib
+, alsa-plugins
 , at-spi2-core
 , libuuid
 , systemd
@@ -178,7 +179,7 @@ stdenv.mkDerivation rec {
   postFixup = ''
     wrapProgram "$out/bin/${longName}" \
       --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.pname}-${gtk3.version}" \
-      --set ALSA_PLUGIN_DIR ${prev.alsa-plugins}/lib/alsa-lib/ \
+      --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib/ \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
   '';
