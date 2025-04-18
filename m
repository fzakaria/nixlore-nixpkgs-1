From: "viserctul" <viserctul@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: add xdg-user-dir to PATH
Date: Fri, 18 Apr 2025 18:39:06 +0000
Message-ID: <399819.patch.9b9869eb7417@nixpkgs.nixlore.dev>
In-Reply-To: <399819@nixpkgs.nixlore.dev>
References: <399819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399819/commits/9b9869eb741782818f53509c0a33e38242542526
X-GitHub-Login: viserctul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 643945b4e574..3ddcf5ad02b8 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -24,6 +24,7 @@
   rustc,
   rustfmt,
   xdotool,
+  xdg-user-dirs,
   pipewire,
   cargo-expand,
   yq,
@@ -205,6 +206,10 @@ flutter.buildFlutterApplication rec {
     cp ../res/scalable.svg $out/share/icons/hicolor/scalable/apps/rustdesk.svg
   '';
 
+  extraWrapProgramArgs = ''
+    --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "rustdesk";
