From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telegram-desktop: make libXcursor hack optional
Date: Mon, 06 Nov 2023 18:38:39 +0000
Message-ID: <265894.patch.185d51620bde@nixpkgs.nixlore.dev>
In-Reply-To: <265894@nixpkgs.nixlore.dev>
References: <265894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265894/commits/185d51620bdea06eba7a26138e3af108c08e2380
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Messing with LD_LIBRARY_PATH can interfere with programs executed by
Telegram.
---
 .../telegram/telegram-desktop/wrapper.nix         | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix
index 7587e3577903..0804e1a22bdc 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix
@@ -5,6 +5,7 @@
 , xdg-utils
 , xorg
 , symlinkJoin
+, xcursorHack ? true
 }:
 
 let
@@ -28,11 +29,17 @@ in symlinkJoin {
   postBuild = ''
     # This is necessary to run Telegram in a pure environment.
     # We also use gappsWrapperArgs from wrapGAppsHook.
-    wrapProgram $out/bin/telegram-desktop \
-      "''${gappsWrapperArgs[@]}" \
-      "''${qtWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : "${xorg.libXcursor}/lib" \
+    wrapperArgs=(
+      "''${gappsWrapperArgs[@]}"
+      "''${qtWrapperArgs[@]}"
       --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+      ${lib.optionalString xcursorHack ''
+        # Hack to load libXcursor on some setups
+        # https://github.com/NixOS/nixpkgs/issues/181176
+        --prefix LD_LIBRARY_PATH : "${xorg.libXcursor}/lib"
+      ''}
+    )
+    wrapProgram $out/bin/telegram-desktop "''${wrapperArgs[@]}"
   '';
 
   passthru = {
