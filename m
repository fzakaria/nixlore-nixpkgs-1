From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mudlet: use upstream patch
Date: Thu, 18 Jan 2024 00:23:23 +0000
Message-ID: <281657.patch.94b3f101bcc4@nixpkgs.nixlore.dev>
In-Reply-To: <281657@nixpkgs.nixlore.dev>
References: <281657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281657/commits/94b3f101bcc43e5bbd82eebb194c7db6d27a760f
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mudlet/darwin-AppKit.patch | 16 ----------------
 pkgs/games/mudlet/default.nix         |  7 ++++++-
 2 files changed, 6 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/games/mudlet/darwin-AppKit.patch

diff --git a/pkgs/games/mudlet/darwin-AppKit.patch b/pkgs/games/mudlet/darwin-AppKit.patch
deleted file mode 100644
index 601a7347c71c..000000000000
--- a/pkgs/games/mudlet/darwin-AppKit.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index d4fbccb3..f687eb9f 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -562,8 +562,10 @@ if(WIN32)
- endif()
-
- if(APPLE)
-+  target_link_libraries(mudlet "-framework AppKit")
-+
-   if(USE_UPDATER)
--    target_link_libraries(mudlet cocoa-qt-glue "-framework AppKit")
-+    target_link_libraries(mudlet cocoa-qt-glue)
-   endif(USE_UPDATER)
-
-   set_target_properties(mudlet PROPERTIES
diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 6e1f551eb919..78a7eb901c50 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , git
 , pkg-config
@@ -66,7 +67,11 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    ./darwin-AppKit.patch
+    (fetchpatch {
+      name = "darwin-AppKit.patch";
+      url = "https://github.com/Mudlet/Mudlet/commit/68cdd404f81a6d16c80068c45fe0f10802f08d9e.patch";
+      hash = "sha256-74FtcjOR/lu9ohtcoup0+gUfCQRznO48zMmb97INhdY=";
+    })
   ];
 
   nativeBuildInputs = [
