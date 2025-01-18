From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ayugram-desktop: 5.8.3 -> 5.10.3
Date: Sat, 18 Jan 2025 12:25:04 +0000
Message-ID: <374793.patch.0d04356b68b9@nixpkgs.nixlore.dev>
In-Reply-To: <374793@nixpkgs.nixlore.dev>
References: <374793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374793/commits/0d04356b68b91b5dad2fcd5338a7b31895cc8400
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 26 ++-------------------
 1 file changed, 2 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index 7cad7d59e3de..2aea6056eb40 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -12,38 +12,16 @@ telegram-desktop.override {
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "ayugram-desktop-unwrapped";
-      version = "5.8.3";
+      version = "5.10.3";
 
       src = fetchFromGitHub {
         owner = "AyuGram";
         repo = "AyuGramDesktop";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-bgfqYI77kxHmFZB6LCdLzeIFv6bfsXXJrrkbz5MD6Q0=";
+        hash = "sha256-ieHIBBm97ZZ+5EK4k3QTkhrazHnhiLNXpQoQFtzn8KY=";
         fetchSubmodules = true;
       };
 
-      # Since the original .desktop file is for Flatpak, we need to fix it
-      postPatch =
-        (previousAttrs.postPatch or "")
-        +
-          lib.optionalString stdenv.hostPlatform.isLinux
-            # Rudiment: related functionality is disabled by disabling the auto-updater
-            # and it breaks the .desktop file in Aylur's Gtk Shell
-            # (with it, it causes the application to not be seen by the app launcher)
-            # https://github.com/AyuGram/AyuGramDesktop/blob/5566a8ca0abe448a7f1865222b64b68ed735ee07/Telegram/SourceFiles/platform/linux/specific_linux.cpp#L455
-            ''
-              substituteInPlace lib/xdg/com.ayugram.desktop.desktop \
-                --replace-fail "DESKTOPINTEGRATION=1 " ""
-            ''
-        +
-          # Since we aren't in Flatpak, "DBusActivatable" has no unit to
-          # activate and it causes the .desktop file to show the error "Could not activate remote peer
-          # 'com.ayugram.desktop': unit failed" (at least on KDE6)
-          ''
-            substituteInPlace lib/xdg/com.ayugram.desktop.desktop \
-              --replace-fail "DBusActivatable=true" ""
-          '';
-
       meta = previousAttrs.meta // {
         mainProgram = if stdenv.hostPlatform.isLinux then "ayugram-desktop" else "AyuGram";
         description = "Desktop Telegram client with good customization and Ghost mode";
