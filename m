From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mangohud: 0.8.0 -> 0.8.1
Date: Wed, 05 Mar 2025 14:47:44 +0000
Message-ID: <387311.patch.6bfbebb7404f@nixpkgs.nixlore.dev>
In-Reply-To: <387311@nixpkgs.nixlore.dev>
References: <387311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387311/commits/6bfbebb7404f5535df0db29e95294c87c0607785
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/mangohud/default.nix     |  9 +----
 pkgs/tools/graphics/mangohud/fix-crash.patch | 40 --------------------
 2 files changed, 2 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/tools/graphics/mangohud/fix-crash.patch

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 8844acdb11c9..16c09eaac462 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -82,14 +82,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mangohud";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "flightlessmango";
     repo = "MangoHud";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-yITiu+2l7PItAmL+6gX9p5Tvf/P8ovttGIo6kJAOqxs=";
+    hash = "sha256-FvPhnOvcYE8vVB5R+ZRmuZxrC9U4GA338V7VAuUlHCE=";
   };
 
   outputs = [
@@ -128,11 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
       libdbus = dbus.lib;
       inherit hwdata;
     })
-
-    # Fix crash when starting hidden
-    # Upstream PR: https://github.com/flightlessmango/MangoHud/pull/1570
-    # FIXME: remove when merged
-    ./fix-crash.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/tools/graphics/mangohud/fix-crash.patch b/pkgs/tools/graphics/mangohud/fix-crash.patch
deleted file mode 100644
index e25d953f300d..000000000000
--- a/pkgs/tools/graphics/mangohud/fix-crash.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From f0d7e4f4b2d362d90bb81d0b10ef5c505b9661ea Mon Sep 17 00:00:00 2001
-From: K900 <me@0upti.me>
-Date: Fri, 14 Feb 2025 11:41:09 +0300
-Subject: [PATCH] mangoapp: don't crash if gpus is not initialized yet
-
-This seems to happen on startup on Steam Deck style gamescope-session setups.
-Just check for gpus = null before trying to access it.
----
- src/app/main.cpp | 10 ++++++----
- 1 file changed, 6 insertions(+), 4 deletions(-)
-
-diff --git a/src/app/main.cpp b/src/app/main.cpp
-index 0c7c13e07e..4d1d3b1277 100644
---- a/src/app/main.cpp
-+++ b/src/app/main.cpp
-@@ -369,8 +369,9 @@ int main(int, char**)
-                 XSync(x11_display, 0);
-                 mangoapp_paused = false;
-                 // resume all GPU threads
--                for (auto gpu : gpus->available_gpus)
--                    gpu->resume();
-+                if (gpus)
-+                    for (auto gpu : gpus->available_gpus)
-+                        gpu->resume();
-             }
-             {
-                 std::unique_lock<std::mutex> lk(mangoapp_m);
-@@ -409,8 +410,9 @@ int main(int, char**)
-             XSync(x11_display, 0);
-             mangoapp_paused = true;
-             // pause all GPUs threads
--            for (auto gpu : gpus->available_gpus)
--                gpu->pause();
-+            if (gpus)
-+                for (auto gpu : gpus->available_gpus)
-+                    gpu->pause();
- 
-             // If mangoapp is hidden, using mangoapp_cv.wait() causes a hang.
-             // Because of this hang, we can't detect if the user presses R_SHIFT + F12,
-
