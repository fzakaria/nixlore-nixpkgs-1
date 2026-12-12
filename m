From: "MoeLeak" <i@leak.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-desktop, _64gram: restore menu bar icons on macOS 27
Date: Sat, 12 Dec 2026 14:24:27 +0000
Message-ID: <601371.patch.837d666c6be5@nixpkgs.nixlore.dev>
In-Reply-To: <601371@nixpkgs.nixlore.dev>
References: <601371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601371/commits/837d666c6be5c0ffc2ea959bf41078b7fbe2ea5b
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: https://github.com/NixOS/nixpkgs/issues/571894
Assisted-by: OpenAI Codex (GPT-6)
---
 .../telegram/telegram-desktop/default.nix     | 45 +++++++++++++------
 1 file changed, 32 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index b0fe18517081..319e56f5a156 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -18,6 +18,17 @@
   libpulseaudio,
   withWebkit ? true,
 }:
+let
+  qtPluginPackages = [
+    qtbase
+    qtimageformats
+    qtsvg
+  ];
+  # wrapQtAppsHook prepends each directory to QT_PLUGIN_PATH.
+  qtPluginPaths = lib.concatMapStringsSep ", " (pkg: "${pkg}/${qtbase.qtPluginPrefix}") (
+    lib.reverseList qtPluginPackages
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
   inherit (finalAttrs.unwrapped)
@@ -36,18 +47,15 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook3
   ];
 
-  buildInputs = [
-    qtbase
-    qtimageformats
-    qtsvg
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    kimageformats
-    qtwayland
-  ]
-  ++ lib.optionals withWebkit [
-    glib-networking
-  ];
+  buildInputs =
+    qtPluginPackages
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      kimageformats
+      qtwayland
+    ]
+    ++ lib.optionals withWebkit [
+      glib-networking
+    ];
 
   qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
     "--prefix"
@@ -80,8 +88,19 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup =
+    # On macOS 27, MenuBarAgent can reject status items after a wrapper calls
+    # execv. Let Launch Services start the app directly. See #571894.
     lib.optionalString stdenv.hostPlatform.isDarwin ''
-      wrapQtApp "$out/Applications/${finalAttrs.meta.mainProgram}.app/Contents/MacOS/${finalAttrs.meta.mainProgram}"
+      program=${lib.escapeShellArg finalAttrs.meta.mainProgram}
+      contents="$out/Applications/$program.app/Contents"
+      cat > "$contents/Resources/qt.conf" <<EOF
+      [Paths]
+      Plugins = ${qtPluginPaths}
+      EOF
+
+      # A launch through the bin symlink fails to locate the bundle resources.
+      unlink "$out/bin"
+      makeQtWrapper "$contents/MacOS/$program" "$out/bin/$program"
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       wrapQtApp "$out/bin/${finalAttrs.meta.mainProgram}"
