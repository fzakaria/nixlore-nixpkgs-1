From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] Avoid top-level `with ...;` in pkgs/games/koboredux/default.nix
Date: Thu, 14 Mar 2024 18:52:59 +0000
Message-ID: <295949.patch.cc8c34839cbe@nixpkgs.nixlore.dev>
In-Reply-To: <295949@nixpkgs.nixlore.dev>
References: <295949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295949/commits/cc8c34839cbef0c8c5da01f1f13dd82c9c199a14
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/koboredux/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/koboredux/default.nix b/pkgs/games/koboredux/default.nix
index 91981fc85fba..fbbb4c411eaf 100644
--- a/pkgs/games/koboredux/default.nix
+++ b/pkgs/games/koboredux/default.nix
@@ -10,9 +10,16 @@
 , useProprietaryAssets ? true
 }:
 
-with lib;
-
 let
+  inherit (lib)
+    and
+    licenses
+    maintainers
+    optional
+    optionalString
+    platforms
+    ;
+
   pname = "koboredux";
   version = "0.7.5.1";
 
