From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] galene: use finalAttrs
Date: Mon, 07 Jul 2025 07:06:37 +0000
Message-ID: <423121.patch.23a28c2d928f@nixpkgs.nixlore.dev>
In-Reply-To: <423121@nixpkgs.nixlore.dev>
References: <423121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423121/commits/23a28c2d928fcde795a56cba71b8fb65ec125cd8
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index 74beb7f8966e..4462e0b61321 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -6,14 +6,14 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "galene";
   version = "0.96.3";
 
   src = fetchFromGitHub {
     owner = "jech";
     repo = "galene";
-    rev = "galene-${version}";
+    tag = "galene-${finalAttrs.version}";
     hash = "sha256-loAiPfwTyPi4BKn4TNgVVde2mO119h443A+HwlLvi4g=";
   };
 
@@ -45,7 +45,7 @@ buildGoModule rec {
   meta = {
     description = "Videoconferencing server that is easy to deploy, written in Go";
     homepage = "https://github.com/jech/galene";
-    changelog = "https://github.com/jech/galene/raw/galene-${version}/CHANGES";
+    changelog = "https://github.com/jech/galene/raw/${finalAttrs.src.tag}/CHANGES";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     teams = [ lib.teams.ngi ];
@@ -54,4 +54,4 @@ buildGoModule rec {
       erdnaxe
     ];
   };
-}
+})
