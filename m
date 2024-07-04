From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emulationstation: nixfmt-rfc-style
Date: Thu, 04 Jul 2024 00:17:22 +0000
Message-ID: <324444.patch.b88906ab32d6@nixpkgs.nixlore.dev>
In-Reply-To: <324444@nixpkgs.nixlore.dev>
References: <324444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324444/commits/b88906ab32d6a81dcad83f79b4af8381ac056560
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emulationstation/package.nix |  9 ++--
 pkgs/by-name/em/emulationstation/sources.nix | 50 ++++++++++----------
 2 files changed, 30 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/em/emulationstation/package.nix b/pkgs/by-name/em/emulationstation/package.nix
index d51db8b96571..8be475d885fc 100644
--- a/pkgs/by-name/em/emulationstation/package.nix
+++ b/pkgs/by-name/em/emulationstation/package.nix
@@ -48,9 +48,7 @@ stdenv.mkDerivation {
     rapidjson
   ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "GL" true)
-  ];
+  cmakeFlags = [ (lib.cmakeBool "GL" true) ];
 
   strictDeps = true;
 
@@ -81,7 +79,10 @@ stdenv.mkDerivation {
     description = "Flexible emulator front-end supporting keyboardless navigation and custom system themes (forked by RetroPie)";
     license = with lib.licenses; [ mit ];
     mainProgram = "emulationstation";
-    maintainers = with lib.maintainers; [ AndersonTorres edwtjo ];
+    maintainers = with lib.maintainers; [
+      AndersonTorres
+      edwtjo
+    ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/em/emulationstation/sources.nix b/pkgs/by-name/em/emulationstation/sources.nix
index ca15e296f4d2..88273e845fee 100644
--- a/pkgs/by-name/em/emulationstation/sources.nix
+++ b/pkgs/by-name/em/emulationstation/sources.nix
@@ -1,35 +1,35 @@
-{
-  fetchFromGitHub,
-}:
+{ fetchFromGitHub }:
 
 {
-  emulationstation = let
-    self = {
-      pname = "emulationstation";
-      version = "2.11.2";
+  emulationstation =
+    let
+      self = {
+        pname = "emulationstation";
+        version = "2.11.2";
 
-      src = fetchFromGitHub {
-        owner = "RetroPie";
-        repo = "EmulationStation";
-        rev = "v${self.version}";
-        hash = "sha256-f2gRkp+3Pp2qnvg2RBzaHPpzhAnwx0+5x1Pe3kD90xE=";
+        src = fetchFromGitHub {
+          owner = "RetroPie";
+          repo = "EmulationStation";
+          rev = "v${self.version}";
+          hash = "sha256-f2gRkp+3Pp2qnvg2RBzaHPpzhAnwx0+5x1Pe3kD90xE=";
+        };
       };
-    };
-  in
+    in
     self;
 
-  pugixml = let
-    self = {
-      pname = "pugixml";
-      version = "1.8.1";
+  pugixml =
+    let
+      self = {
+        pname = "pugixml";
+        version = "1.8.1";
 
-      src = fetchFromGitHub {
-        owner = "zeux";
-        repo = "pugixml";
-        rev = "v${self.version}";
-        hash = "sha256-LbjTN1hnIbqI79C+gCdwuDG0+B/5yXf7hg0Q+cDFIf4=";
+        src = fetchFromGitHub {
+          owner = "zeux";
+          repo = "pugixml";
+          rev = "v${self.version}";
+          hash = "sha256-LbjTN1hnIbqI79C+gCdwuDG0+B/5yXf7hg0Q+cDFIf4=";
+        };
       };
-    };
-  in
+    in
     self;
 }
