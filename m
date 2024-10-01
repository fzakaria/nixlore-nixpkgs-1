From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] gaphor: fix `desktopItems`
Date: Tue, 01 Oct 2024 21:18:04 +0000
Message-ID: <345778.patch.b6411eb1fe18@nixpkgs.nixlore.dev>
In-Reply-To: <345778@nixpkgs.nixlore.dev>
References: <345778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345778/commits/b6411eb1fe18418e21fb107593e8635828919e35
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gaphor/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index 3079a620df45..5f173a945af3 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -51,13 +51,15 @@ buildPythonApplication rec {
     tinycss2
   ];
 
-  desktopItems = makeDesktopItem {
-    name = pname;
-    exec = "gaphor";
-    icon = "gaphor";
-    comment = meta.description;
-    desktopName = "Gaphor";
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = pname;
+      exec = "gaphor";
+      icon = "gaphor";
+      comment = meta.description;
+      desktopName = "Gaphor";
+    })
+  ];
 
   # Disable automatic wrapGAppsHook3 to prevent double wrapping
   dontWrapGApps = true;
