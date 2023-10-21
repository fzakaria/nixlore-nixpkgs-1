From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nordic: qtgraphicaleffects is not needed
Date: Sat, 21 Oct 2023 14:28:02 +0000
Message-ID: <262552.patch.8b4b92edf9c1@nixpkgs.nixlore.dev>
In-Reply-To: <262552@nixpkgs.nixlore.dev>
References: <262552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262552/commits/8b4b92edf9c1b06b88abb9126404c8814504c37c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/nordic/default.nix | 2 --
 pkgs/top-level/all-packages.nix     | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/data/themes/nordic/default.nix b/pkgs/data/themes/nordic/default.nix
index abda1dec6302..8ba19c92a4d3 100644
--- a/pkgs/data/themes/nordic/default.nix
+++ b/pkgs/data/themes/nordic/default.nix
@@ -5,7 +5,6 @@
 , breeze-icons
 , plasma-framework
 , plasma-workspace
-, qtgraphicaleffects
 , jdupes
 }:
 
@@ -88,7 +87,6 @@ stdenv.mkDerivation rec {
     breeze-icons
     plasma-framework
     plasma-workspace
-    qtgraphicaleffects
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e04e7fcdacf6..0dc5515da227 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29746,7 +29746,7 @@ with pkgs;
   };
 
   nordic = callPackage ../data/themes/nordic {
-    inherit (libsForQt5) breeze-icons plasma-framework plasma-workspace qtgraphicaleffects;
+    inherit (libsForQt5) breeze-icons plasma-framework plasma-workspace;
   };
 
   nordzy-cursor-theme = callPackage ../data/icons/nordzy-cursor-theme { };
