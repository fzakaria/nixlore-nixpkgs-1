From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] webcord-vencord: fix meta
Date: Sat, 04 May 2024 06:21:09 +0000
Message-ID: <308993.patch.22b2188e12f0@nixpkgs.nixlore.dev>
In-Reply-To: <308993@nixpkgs.nixlore.dev>
References: <308993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308993/commits/22b2188e12f003f6b38ff7c0a918e829a4707604
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webcord-vencord/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/we/webcord-vencord/package.nix b/pkgs/by-name/we/webcord-vencord/package.nix
index 1a8bd03471e1..352e372d00ad 100644
--- a/pkgs/by-name/we/webcord-vencord/package.nix
+++ b/pkgs/by-name/we/webcord-vencord/package.nix
@@ -16,14 +16,13 @@ webcord.overrideAttrs (old: {
     })
   ];
 
-  meta =
-    with lib;
-    old.meta
-    // {
-      description = "Webcord with Vencord web extension";
-      maintainers = with maintainers; [
-        FlafyDev
-        NotAShelf
-      ];
-    };
+  meta = {
+    inherit (old.meta) license mainProgram platforms;
+
+    description = "Webcord with Vencord web extension";
+    maintainers = with lib.maintainers; [
+      FlafyDev
+      NotAShelf
+    ];
+  };
 })
