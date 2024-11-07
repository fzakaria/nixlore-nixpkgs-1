From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] teamspeak_client: make libredirect a regular runtimeDep
Date: Thu, 07 Nov 2024 07:24:00 +0000
Message-ID: <354161.patch.56a739f756c9@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/56a739f756c9f427e1a99d9f719d4944f5c623b8
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a need to preload here
---
 .../networking/instant-messengers/teamspeak/client.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 4a3ca9352b52..649d4b9f994e 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -48,6 +48,7 @@ let
     libpulseaudio
     libsForQt5.quazip
     libcxx
+    libredirect
   ] ++ (with qt5; [
     qtbase
     qtwebengine
@@ -141,7 +142,6 @@ stdenv.mkDerivation rec {
       ln -s $out/lib/teamspeak/ts3client $out/bin/ts3client
 
       wrapProgram $out/bin/ts3client \
-        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
         --set QT_PLUGIN_PATH "${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}" \
     '' # wayland is currently broken, remove when TS3 fixes that
     + ''
