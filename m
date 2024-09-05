From: "nebunebu" <nebu.nebuchadnezzar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotube: 3.7.1 -> 3.8.0
Date: Thu, 05 Sep 2024 03:42:35 +0000
Message-ID: <339705.patch.657bb5c4244c@nixpkgs.nixlore.dev>
In-Reply-To: <339705@nixpkgs.nixlore.dev>
References: <339705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339705/commits/657bb5c4244c153ebcdf8f06eca575e1efce93c8
X-GitHub-Login: nebunebu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotube/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
index f2f9cbc23d27..0ddb42d15805 100644
--- a/pkgs/by-name/sp/spotube/package.nix
+++ b/pkgs/by-name/sp/spotube/package.nix
@@ -9,17 +9,19 @@
   makeWrapper,
   undmg,
   wrapGAppsHook3,
+  gtk3,
+  libsoup_3,
+  webkitgtk_4_1,
 
   libappindicator,
   libnotify,
-  libsecret,
   mpv-unwrapped,
   xdg-user-dirs,
 }:
 
 let
   pname = "spotube";
-  version = "3.7.1";
+  version = "3.8.0";
 
   meta = {
     description = "Open source, cross-platform Spotify client compatible across multiple platforms";
@@ -53,7 +55,7 @@ let
 
     src = fetchArtifact {
       filename = "Spotube-macos-universal.dmg";
-      hash = "sha256-EYgjVXO/ztIsVYzEHe14YgXbQTclQIht9Qqr8ewHU8w=";
+      hash = "sha256-qQDbGRnia8JAclm2AgT2FCxhYS6WoNuDWIMbG76pDB0=";
     };
 
     sourceRoot = ".";
@@ -77,7 +79,7 @@ let
 
     src = fetchArtifact {
       filename = "Spotube-linux-x86_64.deb";
-      hash = "sha256-JKp2RMYNfdBzywqlBpTaHL1iD+E71EL8xY+nzkdA3us=";
+      hash = "sha256-xgwHRaFeQ182kRhUzCEvMx56WyPnHu8aCDyQ5wzVKRw=";
     };
 
     nativeBuildInputs = [
@@ -88,10 +90,12 @@ let
     ];
 
     buildInputs = [
+      gtk3
       libappindicator
       libnotify
-      libsecret
+      libsoup_3
       mpv-unwrapped
+      webkitgtk_4_1
     ];
 
     dontWrapGApps = true;
