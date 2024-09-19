From: "Marley" <marleypowell9@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microsoft-edge: Add alsa-plugins path to ALSA_PLUGIN_DIR
Date: Thu, 19 Sep 2024 08:28:31 +0000
Message-ID: <342987.patch.5410f08a32df@nixpkgs.nixlore.dev>
In-Reply-To: <342987@nixpkgs.nixlore.dev>
References: <342987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342987/commits/5410f08a32dfbc86d4671be7ba5e5302de942f13
X-GitHub-Login: marleypowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/microsoft-edge/browser.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
index 71791ac71180..2da6c1865220 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/browser.nix
@@ -178,6 +178,7 @@ stdenv.mkDerivation rec {
   postFixup = ''
     wrapProgram "$out/bin/${longName}" \
       --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.pname}-${gtk3.version}" \
+      --set ALSA_PLUGIN_DIR ${prev.alsa-plugins}/lib/alsa-lib/ \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
   '';
