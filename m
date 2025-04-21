From: "Daryl Ronningen" <relms@relms.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry: 1.2.7 -> 1.2.10
Date: Mon, 21 Apr 2025 23:47:53 +0000
Message-ID: <400692.patch.4b6cffea2d3b@nixpkgs.nixlore.dev>
In-Reply-To: <400692@nixpkgs.nixlore.dev>
References: <400692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400692/commits/4b6cffea2d3b138c642e13325cbb3c5fbba46f8a
X-GitHub-Login: Relms12345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://raw.githubusercontent.com/jonaski/strawberry/1.2.10/Changelog
---
 pkgs/applications/audio/strawberry/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
index 2480587792a9..82ff1403965f 100644
--- a/pkgs/applications/audio/strawberry/default.nix
+++ b/pkgs/applications/audio/strawberry/default.nix
@@ -32,6 +32,8 @@
   taglib,
   util-linux,
   wrapQtAppsHook,
+  sparsehash,
+  rapidjson,
 }:
 
 let
@@ -40,13 +42,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "strawberry";
-  version = "1.2.7";
+  version = "1.2.10";
 
   src = fetchFromGitHub {
     owner = "jonaski";
     repo = pname;
     rev = version;
-    hash = "sha256-EJE6GDyXYMjJUQeTRgmjd0HX3hf4ajSRGsv/2s2oItc=";
+    hash = "sha256-ByZHyHkMlU571QSu1bbYZC7aEX4Jc8N3j05WbXRQaBY=";
   };
 
   # the big strawberry shown in the context menu is *very* much in your face, so use the grey version instead
@@ -73,6 +75,8 @@ stdenv.mkDerivation rec {
       qtbase
       sqlite
       taglib
+      sparsehash
+      rapidjson
     ]
     ++ optionals stdenv.hostPlatform.isLinux [
       libgpod
