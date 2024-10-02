From: "Mel Bourgeois" <mason.bourgeois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] beatsabermodmanager: fix scheme handlers
Date: Wed, 02 Oct 2024 08:03:34 +0000
Message-ID: <345883.patch.23240bf0e3b6@nixpkgs.nixlore.dev>
In-Reply-To: <345883@nixpkgs.nixlore.dev>
References: <345883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345883/commits/23240bf0e3b668a550dc4f0865991c6f6a7936ac
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/beatsabermodmanager/package.nix        | 55 ++++++++++++-------
 1 file changed, 36 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/be/beatsabermodmanager/package.nix b/pkgs/by-name/be/beatsabermodmanager/package.nix
index 5c7f1c0f56bd..5e13c23cb8b6 100644
--- a/pkgs/by-name/be/beatsabermodmanager/package.nix
+++ b/pkgs/by-name/be/beatsabermodmanager/package.nix
@@ -48,25 +48,42 @@ buildDotnetModule rec {
     ''--suffix PATH : "${lib.makeBinPath [ xdg-utils ]}"''
   ];
 
-  desktopItems = [
-    (makeDesktopItem {
-      desktopName = "BeatSaberModManager";
-      name = "BeatSaberModManager";
-      exec = "BeatSaberModManager";
-      # icon = "osu!";
-      comment = meta.description;
-      type = "Application";
-      categories = [
-        "Game"
-        "Utility"
-      ];
-      mimeTypes = [
-        "x-scheme-handler/beatsaver"
-        "x-scheme-handler/modelsaber"
-        "x-scheme-handler/bsplaylist"
-      ];
-    })
-  ];
+  desktopItems =
+    [
+      (makeDesktopItem {
+        name = "BeatSaberModManager";
+        desktopName = "BeatSaberModManager";
+        exec = "BeatSaberModManager";
+        # icon = "osu!";
+        comment = meta.description;
+        type = "Application";
+        categories = [
+          "Game"
+          "Utility"
+        ];
+      })
+    ]
+    ++ (map
+      (
+        protocol:
+        makeDesktopItem {
+          name = "BeatSaberModManager-url-${protocol}";
+          desktopName = "BeatSaberModManager";
+          comment = "URL:${protocol} Protocol";
+          type = "Application";
+          categories = [ "Utility" ];
+          exec = "BeatSaberModManager --install %u";
+          terminal = false;
+          noDisplay = true;
+          mimeTypes = [ "x-scheme-handler/${protocol}" ];
+        }
+      )
+      [
+        "beatsaver"
+        "modelsaber"
+        "bsplaylist"
+      ]
+    );
 
   meta = with lib; {
     description = "Yet another mod installer for Beat Saber, heavily inspired by ModAssistant";
