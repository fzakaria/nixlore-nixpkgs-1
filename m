From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron: add ozoneFlags to passthru
Date: Sun, 10 Mar 2024 00:28:59 +0000
Message-ID: <294601.patch.8feee76eebb7@nixpkgs.nixlore.dev>
In-Reply-To: <294601@nixpkgs.nixlore.dev>
References: <294601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294601/commits/8feee76eebb77b9e1b2c84619ec915e11ec06b8a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is intended to create a new standard attribute for packages
implementing `NIXOS_OZONE_WL` that can be easily overriden by users
---
 pkgs/development/tools/electron/binary/generic.nix | 6 +++++-
 pkgs/development/tools/electron/common.nix         | 2 ++
 pkgs/development/tools/electron/wrapper.nix        | 2 +-
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index daa0c81d2e05..d38942241e1e 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -4,6 +4,7 @@
 , makeWrapper
 , fetchurl
 , wrapGAppsHook
+, electron
 , glib
 , gtk3
 , unzip
@@ -70,7 +71,10 @@ let
   common = platform: {
     inherit pname version meta;
     src = fetcher version (get tags platform) (get hashes platform);
-    passthru.headers = headersFetcher version hashes.headers;
+    passthru = {
+      headers = headersFetcher version hashes.headers;
+      inherit (electron) ozoneFlags;
+    };
   };
 
   electronLibPath = lib.makeLibraryPath ([
diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 823b45971139..5901abc1582f 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -197,6 +197,8 @@ in (chromium.override { upstream-info = info.chromium; }).mkDerivation (base: {
         runHook postInstall
       '';
     };
+
+    ozoneFlags = "--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer --enable-wayland-ime";
   };
 
   meta = with lib; {
diff --git a/pkgs/development/tools/electron/wrapper.nix b/pkgs/development/tools/electron/wrapper.nix
index 5ecb0387b6a8..88a1dc9aa2e0 100644
--- a/pkgs/development/tools/electron/wrapper.nix
+++ b/pkgs/development/tools/electron/wrapper.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
 
   passthru = {
     unwrapped = electron-unwrapped;
-    inherit (electron-unwrapped) headers;
+    inherit (electron-unwrapped) headers ozoneFlags;
   };
   inherit (electron-unwrapped) meta;
 }
