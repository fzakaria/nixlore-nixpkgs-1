From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] ente-auth: fix `desktopItems`
Date: Tue, 01 Oct 2024 21:17:58 +0000
Message-ID: <345778.patch.1dc5de050946@nixpkgs.nixlore.dev>
In-Reply-To: <345778@nixpkgs.nixlore.dev>
References: <345778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345778/commits/1dc5de050946e6a8646b95876ae61e60b020381b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-auth/package.nix | 32 ++++++++++++++-------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index 72b46f10e142..e39d90866813 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -59,21 +59,23 @@ flutter324.buildFlutterApplication rec {
 
   # Based on https://github.com/ente-io/ente/blob/main/auth/linux/packaging/rpm/make_config.yaml
   # and https://github.com/ente-io/ente/blob/main/auth/linux/packaging/ente_auth.appdata.xml
-  desktopItems = makeDesktopItem {
-    name = "ente_auth";
-    exec = "ente_auth";
-    icon = "ente-auth";
-    desktopName = "Ente Auth";
-    genericName = "Ente Authentication";
-    comment = "Open source 2FA authenticator, with end-to-end encrypted backups";
-    categories = [ "Utility" ];
-    keywords = [
-      "Authentication"
-      "2FA"
-    ];
-    mimeTypes = [ "x-scheme-handler/enteauth" ];
-    startupNotify = false;
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ente_auth";
+      exec = "ente_auth";
+      icon = "ente-auth";
+      desktopName = "Ente Auth";
+      genericName = "Ente Authentication";
+      comment = "Open source 2FA authenticator, with end-to-end encrypted backups";
+      categories = [ "Utility" ];
+      keywords = [
+        "Authentication"
+        "2FA"
+      ];
+      mimeTypes = [ "x-scheme-handler/enteauth" ];
+      startupNotify = false;
+    })
+  ];
 
   postInstall = ''
     FAV=$out/app/data/flutter_assets/assets/icons/auth-icon.png
