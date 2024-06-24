From: "sdaqo" <sdaqo.dev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] memento: move qt6 libs into buildInputs instead of nativeBuildInputs
Date: Mon, 24 Jun 2024 21:59:18 +0000
Message-ID: <322276.patch.e4b5047a73e2@nixpkgs.nixlore.dev>
In-Reply-To: <322276@nixpkgs.nixlore.dev>
References: <322276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322276/commits/e4b5047a73e280efe8fb55d8cde6fab6cbb51ed5
X-GitHub-Login: sdaqo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/memento/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/memento/default.nix b/pkgs/applications/video/memento/default.nix
index cb5ad398ff09..0c993de2fcab 100644
--- a/pkgs/applications/video/memento/default.nix
+++ b/pkgs/applications/video/memento/default.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     makeWrapper
-    qt6.qtbase
-    qt6.qtsvg
-    qt6.qtwayland
     wrapQtAppsHook
   ];
 
   buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtwayland
     sqlite
     json_c
     libzip
