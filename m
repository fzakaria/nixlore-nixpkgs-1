From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] gtklock-playerctl-module: 3.0.0 -> 4.0.0
Date: Wed, 23 Oct 2024 08:27:46 +0000
Message-ID: <350671.patch.8c307b51efbb@nixpkgs.nixlore.dev>
In-Reply-To: <350671@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671/commits/8c307b51efbbdf6ee8e7c513e17d3cb11efdd432
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gt/gtklock-playerctl-module/package.nix   | 35 +++++++++++--------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock-playerctl-module/package.nix b/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
index 356c04fb82c1..847f17305747 100644
--- a/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
+++ b/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
@@ -2,38 +2,45 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  meson,
+  ninja,
   pkg-config,
   gtk3,
   playerctl,
-  libsoup,
+  libsoup_3,
+  gtklock,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gtklock-playerctl-module";
-  version = "3.0.0";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "jovanlanik";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-eN4E3+jv8IyRvV8pvfCjCc6pl8y7qSLRlj7tYkX0JrE=";
+    repo = "gtklock-playerctl-module";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-YlnZxp06Bb8eIgZhCvbiX6jgnNuGoSv4wx0N4AD1V7o=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
 
   buildInputs = [
     gtk3
     playerctl
-    libsoup
+    libsoup_3
   ];
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  passthru.tests.testModule = gtklock.testModule finalAttrs.finalPackage;
 
-  meta = with lib; {
+  meta = {
     description = "Gtklock module adding media player controls to the lockscreen";
     homepage = "https://github.com/jovanlanik/gtklock-playerctl-module";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ aleksana ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
   };
-}
+})
