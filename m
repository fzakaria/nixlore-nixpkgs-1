From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] teamspeak_client: don't wrap a symlink
Date: Sun, 21 Apr 2024 22:11:06 +0000
Message-ID: <305852.patch.a1f0181a5b22@nixpkgs.nixlore.dev>
In-Reply-To: <305852@nixpkgs.nixlore.dev>
References: <305852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305852/commits/a1f0181a5b221b4dd48a64d8ab0c67b665311dd3
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wrap the original location instead
---
 .../networking/instant-messengers/teamspeak/client.nix       | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 45197d2d7086..4c2208568419 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -90,11 +90,8 @@ stdenv.mkDerivation rec {
       cp pluginsdk/docs/client_html/images/logo.png $out/share/icons/hicolor/64x64/apps/teamspeak.png
       cp ${desktopItem}/share/applications/* $out/share/applications/
 
-      # Make a symlink to the binary from bin.
       mkdir -p $out/bin/
-      ln -s $out/lib/teamspeak/ts3client $out/bin/ts3client
-
-      wrapProgram $out/bin/ts3client \
+      makeWrapper $out/lib/teamspeak/ts3client $out/bin/ts3client \
         --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
         --set QT_PLUGIN_PATH "${qtbase}/${qtbase.qtPluginPrefix}" \
     '' /* wayland is currently broken, remove when TS3 fixes that */ + ''
