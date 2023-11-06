From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telegram-desktop: split wrapper to own derivation
Date: Mon, 06 Nov 2023 18:38:38 +0000
Message-ID: <265894.patch.bd96664d5299@nixpkgs.nixlore.dev>
In-Reply-To: <265894@nixpkgs.nixlore.dev>
References: <265894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265894/commits/bd96664d5299edb24a57f87aabd02d1dfe56da5c
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows modifying the wrapper without rebuilding tdesktop.
---
 .../telegram/telegram-desktop/default.nix     | 21 +--------
 .../telegram/telegram-desktop/wrapper.nix     | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 +-
 3 files changed, 47 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 3687379f8b4f..376ac867c192 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -9,8 +9,6 @@
 , ninja
 , python3
 , gobject-introspection
-, wrapGAppsHook
-, wrapQtAppsHook
 , extra-cmake-modules
 , qtbase
 , qtwayland
@@ -52,8 +50,6 @@
 , libXtst
 , libthai
 , libdatrie
-, xdg-utils
-, xorg
 , libsysprof-capture
 , libpsl
 , brotli
@@ -103,7 +99,7 @@ let
   });
 in
 stdenv.mkDerivation rec {
-  pname = "telegram-desktop";
+  pname = "telegram-desktop-unwrapped";
   version = "4.11.3";
 
   src = fetchFromGitHub {
@@ -135,8 +131,7 @@ stdenv.mkDerivation rec {
       --replace '"libwebkitgtk-6.0.so.4"' '"${webkitgtk_6_0}/lib/libwebkitgtk-6.0.so.4"'
   '';
 
-  # We want to run wrapProgram manually (with additional parameters)
-  dontWrapGApps = true;
+  # This is an unwrapped package
   dontWrapQtApps = true;
 
   nativeBuildInputs = [
@@ -145,8 +140,6 @@ stdenv.mkDerivation rec {
     ninja
     python3
     gobject-introspection
-    wrapGAppsHook
-    wrapQtAppsHook
     extra-cmake-modules
   ];
 
@@ -211,16 +204,6 @@ stdenv.mkDerivation rec {
     export GI_GIR_PATH="$XDG_DATA_DIRS"
   '';
 
-  postFixup = ''
-    # This is necessary to run Telegram in a pure environment.
-    # We also use gappsWrapperArgs from wrapGAppsHook.
-    wrapProgram $out/bin/telegram-desktop \
-      "''${gappsWrapperArgs[@]}" \
-      "''${qtWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : "${xorg.libXcursor}/lib" \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
-  '';
-
   passthru = {
     inherit tg_owt;
     updateScript = nix-update-script { };
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix
new file mode 100644
index 000000000000..7587e3577903
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix
@@ -0,0 +1,43 @@
+{ lib
+, telegram-desktop-unwrapped
+, wrapGAppsHook
+, wrapQtAppsHook
+, xdg-utils
+, xorg
+, symlinkJoin
+}:
+
+let
+  telegram = telegram-desktop-unwrapped;
+in symlinkJoin {
+  name = "telegram-desktop-${telegram.version}";
+
+  paths = [ telegram ];
+
+  # We want to run wrapProgram manually (with additional parameters)
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+    wrapQtAppsHook
+  ];
+
+  inherit (telegram) buildInputs;
+
+  postBuild = ''
+    # This is necessary to run Telegram in a pure environment.
+    # We also use gappsWrapperArgs from wrapGAppsHook.
+    wrapProgram $out/bin/telegram-desktop \
+      "''${gappsWrapperArgs[@]}" \
+      "''${qtWrapperArgs[@]}" \
+      --prefix LD_LIBRARY_PATH : "${xorg.libXcursor}/lib" \
+      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+  '';
+
+  passthru = {
+    inherit (telegram) tg_owt;
+  };
+
+  inherit (telegram) meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7944d3273207..d9ad0938c852 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35735,7 +35735,8 @@ with pkgs;
 
   taskopen = callPackage ../applications/misc/taskopen { };
 
-  telegram-desktop = qt6Packages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop { };
+  telegram-desktop-unwrapped = qt6Packages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop { };
+  telegram-desktop = qt6Packages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop/wrapper.nix { };
 
   telegram-bot-api = callPackage ../servers/telegram-bot-api { };
 
