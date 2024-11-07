From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] teamspeak3: drop 'arch' variable
Date: Thu, 07 Nov 2024 07:24:11 +0000
Message-ID: <354161.patch.93a01b05975a@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/93a01b05975ad74b0b02cd409f5d0a2847b43949
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variable is always set to "amd64", so there's no point keeping it.
If there's an aarch64 version in future it can be added back.
---
 pkgs/by-name/te/teamspeak3/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
index d47810b46132..01e5739b169f 100644
--- a/pkgs/by-name/te/teamspeak3/package.nix
+++ b/pkgs/by-name/te/teamspeak3/package.nix
@@ -14,8 +14,6 @@
 }:
 
 let
-  arch = "amd64";
-
   pluginsdk = fetchzip {
     url = "https://files.teamspeak-services.com/releases/sdk/3.3.1/ts_sdk_3.3.1.zip";
     hash = "sha256-wx4pBZHpFPoNvEe4xYE80KnXGVda9XcX35ho4R8QxrQ=";
@@ -28,7 +26,7 @@ stdenv.mkDerivation rec {
   version = "3.6.2";
 
   src = fetchurl {
-    url = "https://files.teamspeak-services.com/releases/client/${version}/TeamSpeak3-Client-linux_${arch}-${version}.run";
+    url = "https://files.teamspeak-services.com/releases/client/${version}/TeamSpeak3-Client-linux_amd64-${version}.run";
     hash = "sha256-WfEQQ4lxoj+QSnAOfdCoEc+Z1Oa5dbo6pFli1DsAZCI=";
   };
 
@@ -67,7 +65,7 @@ stdenv.mkDerivation rec {
     # Run the installer script non-interactively
     echo -e '\ny' | PAGER=cat sh -e $src
 
-    mv TeamSpeak3-Client-linux_${arch}/* .
+    cd TeamSpeak3-Client-linux_amd64
 
     runHook postUnpack
   '';
@@ -81,7 +79,7 @@ stdenv.mkDerivation rec {
     rm QtWebEngineProcess
     rm qt.conf
 
-    mv ts3client_linux_${arch} ts3client
+    mv ts3client_linux_amd64 ts3client
 
     # Our libquazip's so name has this suffix and there is no symlink
     patchelf --replace-needed libquazip.so libquazip1-qt5.so ts3client error_report
