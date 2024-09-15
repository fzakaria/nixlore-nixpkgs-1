From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotube: 3.8.0 -> 3.8.1, fix webview
Date: Sun, 15 Sep 2024 14:25:14 +0000
Message-ID: <342081.patch.d6725bb4e318@nixpkgs.nixlore.dev>
In-Reply-To: <342081@nixpkgs.nixlore.dev>
References: <342081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342081/commits/d6725bb4e318c25f5d6f909cad7ea3e7688ab238
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotube/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index 0ddb42d15805..38be57a23ebe 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -9,19 +9,20 @@
   makeWrapper,
   undmg,
   wrapGAppsHook3,
-  gtk3,
-  libsoup_3,
-  webkitgtk_4_1,
 
+  glib-networking,
+  gtk3,
   libappindicator,
   libnotify,
+  libsoup_3,
   mpv-unwrapped,
   xdg-user-dirs,
+  webkitgtk_4_1,
 }:
 
 let
   pname = "spotube";
-  version = "3.8.0";
+  version = "3.8.1";
 
   meta = {
     description = "Open source, cross-platform Spotify client compatible across multiple platforms";
@@ -55,7 +56,7 @@ let
 
     src = fetchArtifact {
       filename = "Spotube-macos-universal.dmg";
-      hash = "sha256-qQDbGRnia8JAclm2AgT2FCxhYS6WoNuDWIMbG76pDB0=";
+      hash = "sha256-NbKFvg50n/GByVU6/vNLmTTV9bhIhl3AxlwAcG60KVY=";
     };
 
     sourceRoot = ".";
@@ -79,7 +80,7 @@ let
 
     src = fetchArtifact {
       filename = "Spotube-linux-x86_64.deb";
-      hash = "sha256-xgwHRaFeQ182kRhUzCEvMx56WyPnHu8aCDyQ5wzVKRw=";
+      hash = "sha256-R/yHXx29T/7NNc1L1AmevzXp1k98qnmvOEd3cfSlJuA=";
     };
 
     nativeBuildInputs = [
@@ -90,6 +91,7 @@ let
     ];
 
     buildInputs = [
+      glib-networking
       gtk3
       libappindicator
       libnotify
