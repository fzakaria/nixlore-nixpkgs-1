From: "OulipianSummer" <benbow.drew@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] everforest-gtk-theme: revise package metadata according to feedback
Date: Wed, 22 May 2024 19:08:26 +0000
Message-ID: <313761.patch.cf27cbd0de4c@nixpkgs.nixlore.dev>
In-Reply-To: <313761@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761/commits/cf27cbd0de4cab1158f52e7909393f34bef53aa1
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/everforest-gtk-theme/default.nix   | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/data/themes/everforest-gtk-theme/default.nix b/pkgs/data/themes/everforest-gtk-theme/default.nix
index fa6ff419a30d..b50611ee6e4c 100644
--- a/pkgs/data/themes/everforest-gtk-theme/default.nix
+++ b/pkgs/data/themes/everforest-gtk-theme/default.nix
@@ -1,25 +1,31 @@
-{ lib, stdenv, fetchurl}:
+{ lib, stdenvNoCC, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
-  pname = "Everforest-GTK-Theme";
-  version = "1.0";
+stdenvNoCC.mkDerivation rec {
+  pname = "everforest-gtk-theme";
+  version = "0-unstable-2023-03-20";
 
-  src = fetchurl {
-    url = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme/archive/refs/heads/master.tar.gz";
-    sha256 = "2gmSMW/yUdinvZ/Jaw6GyfEL/CBqYKtw0QrYWy9KrL0=";
+  src = fetchFromGitHub {
+    owner = "Fausto-Korpsvart";
+    repo = "Everforest-GTK-Theme";
+    rev = "8481714cf9ed5148694f1916ceba8fe21e14937b";
+    sha256 = "NO12ku8wnW/qMHKxi5TL/dqBxH0+cZbe+fU0iicb9JU=";
   };
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/themes
     rm -rf README.md LICENSE icons extra
     cp -r themes/* $out/share/themes/
+
+    runHook postInstall
   '';
 
   meta = with lib; {
     description = "Everforest theme for GTK based desktop environments";
     homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
-    license = licenses.gpl3Only;
-    platforms = platforms.unix;
+    license = licenses.gpl3Plus;
+    platforms = platforms.all;
     maintainers = [ maintainers.OulipianSummer ];
   };
 }
