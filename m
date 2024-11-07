From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] teamspeak_client: run phase hooks
Date: Thu, 07 Nov 2024 07:23:59 +0000
Message-ID: <354161.patch.0f029a19c62b@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/0f029a19c62beb5064d0dab178d0414e9dcfd9d1
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/teamspeak/client.nix          | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index 57118a5b95ed..4a3ca9352b52 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -94,11 +94,17 @@ stdenv.mkDerivation rec {
   # + PAGER_PATH=
   # it's looking for a dependency and didn't find it. Check the script and make sure the dep is in nativeBuildInputs.
   unpackPhase = ''
+    runHook preUnpack
+
     echo -e '\ny' | PAGER=cat sh -xe $src
     cd TeamSpeak*
+
+    runHook postUnpack
   '';
 
   buildPhase = ''
+    runHook preBuild
+
     mv ts3client_linux_${arch} ts3client
     echo "patching ts3client..."
     patchelf --replace-needed libquazip.so ${libsForQt5.quazip}/lib/libquazip1-qt5.so ts3client
@@ -107,10 +113,14 @@ stdenv.mkDerivation rec {
       --set-rpath ${lib.makeLibraryPath deps} \
       --force-rpath \
       ts3client
+
+    runHook postBuild
   '';
 
   installPhase =
     ''
+      runHook preInstall
+
       # Delete unecessary libraries - these are provided by nixos.
       rm *.so.* *.so
       rm QtWebEngineProcess
@@ -137,6 +147,8 @@ stdenv.mkDerivation rec {
     + ''
       --set QT_QPA_PLATFORM xcb \
       --set NIX_REDIRECTS /usr/share/X11/xkb=${xkeyboard_config}/share/X11/xkb
+
+      runHook postInstall
     '';
 
   dontStrip = true;
