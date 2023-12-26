From: "Shiroki Satsuki" <me@shirok1.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dosbox-staging: add Apple SDK framework dependencies
Date: Tue, 26 Dec 2023 16:55:22 +0000
Message-ID: <276944.patch.54166a1e21aa@nixpkgs.nixlore.dev>
In-Reply-To: <276944@nixpkgs.nixlore.dev>
References: <276944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276944/commits/54166a1e21aa6907e789e1b95c7f3941f737ccf9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosbox-staging/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index 8048bfad2ad8..ed2161e455e8 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -7,6 +7,7 @@
 , SDL2_net
 , alsa-lib
 , copyDesktopItems
+, darwin
 , fluidsynth
 , glib
 , gtest
@@ -88,7 +89,11 @@ stdenv.mkDerivation (finalAttrs: {
     speexdsp
   ] ++ lib.optionals stdenv.isLinux [
     alsa-lib
-  ];
+  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    AudioUnit
+    Carbon
+    Cocoa
+  ]);
 
   desktopItems = [
     (makeDesktopItem {
