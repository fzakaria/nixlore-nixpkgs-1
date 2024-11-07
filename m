From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] teamspeak_client: install to opt/ subdirectory
Date: Thu, 07 Nov 2024 07:24:06 +0000
Message-ID: <354161.patch.2568cfa34889@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/2568cfa348896fc53df0cc3dfe41bf34fef5acb5
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a library.

This actually matters somewhat because lib/ is installed into the system-wide
path on NixOS for whatever reason.
---
 .../networking/instant-messengers/teamspeak/client.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index ecb191fa8563..6cd0b0a3e4a0 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -109,14 +109,14 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/lib/teamspeak
-    mv * $out/lib/teamspeak/
+    mkdir -p $out/opt/teamspeak
+    mv * $out/opt/teamspeak/
 
     # Grab the desktop icon from the plugin sdk
     install ${pluginsdk}/doc/_static/logo.png -D $out/share/icons/hicolor/64x64/apps/teamspeak.png
 
     mkdir -p $out/bin/
-    ln -s $out/lib/teamspeak/ts3client $out/bin/ts3client
+    ln -s $out/opt/teamspeak/ts3client $out/bin/ts3client
 
     runHook postInstall
   '';
