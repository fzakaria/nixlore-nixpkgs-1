From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defaultPkgConfigPackages: fix eval
Date: Thu, 03 Apr 2025 15:09:51 +0000
Message-ID: <395782.patch.ebc8f41992b4@nixpkgs.nixlore.dev>
In-Reply-To: <395782@nixpkgs.nixlore.dev>
References: <395782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395782/commits/ebc8f41992b45eaf77e8a68fc5097841c38644b4
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix                | 4 +---
 pkgs/top-level/pkg-config/pkg-config-data.json | 6 +++---
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9753eda1b4ac..d65d67ca1191 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -125,9 +125,7 @@ with pkgs;
 
   defaultPkgConfigPackages =
     # We don't want nix-env -q to enter this, because all of these are aliases.
-    dontRecurseIntoAttrs (import ./pkg-config/defaultPkgConfigPackages.nix pkgs) // {
-      __attrsFailEvaluation = true;
-    };
+    dontRecurseIntoAttrs (import ./pkg-config/defaultPkgConfigPackages.nix pkgs);
 
   ### Nixpkgs maintainer tools
 
diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 5705c8ad4c70..83885cd85cb5 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -395,7 +395,7 @@
     },
     "javascriptcoregtk-4.0": {
       "attrPath": [
-        "webkitgtk"
+        "webkitgtk_4_0"
       ]
     },
     "lapack": {
@@ -837,12 +837,12 @@
     },
     "webkit2gtk-4.0": {
       "attrPath": [
-        "webkitgtk"
+        "webkitgtk_4_0"
       ]
     },
     "webkit2gtk-web-extension-4.0": {
       "attrPath": [
-        "webkitgtk"
+        "webkitgtk_4_0"
       ]
     },
     "x11": {
