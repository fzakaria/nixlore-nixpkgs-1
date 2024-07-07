From: "Jan Kremer" <mail@jankremer.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] prettier-plugin-go-template: fix package
Date: Sun, 07 Jul 2024 16:42:11 +0000
Message-ID: <325309.patch.2dd7649ec44b@nixpkgs.nixlore.dev>
In-Reply-To: <325309@nixpkgs.nixlore.dev>
References: <325309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325309/commits/2dd7649ec44b62879fd71321a4240a7ad5abdb05
X-GitHub-Login: jukremer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier-plugin-go-template/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
index eaef0bfba857..6f702278dd59 100644
--- a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
+++ b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
@@ -4,23 +4,24 @@
   fetchFromGitHub,
 }:
 
-buildNpmPackage {
+buildNpmPackage rec {
   pname = "prettier-plugin-go-template";
 
   src = fetchFromGitHub {
     owner = "NiklasPor";
-    repo = "prettier-plugin-go-template";
+    repo = pname;
     rev = "d91c82e1377b89592ea3365e7e5569688fbc7954";
     hash = "sha256-3Tvh+OzqDTtzoaTp5dZpgEQiNA2Y2dbyq4SV9Od499A=";
   };
 
   npmDepsHash = "sha256-PpJnVZFRxpUHux2jIBDtyBS4qNo6IJY4kwTAq6stEVQ=";
 
+  dontNpmBuild = true;
+
   meta = {
     description = "Fixes prettier formatting for go templates";
     homepage = "https://github.com/NiklasPor/prettier-plugin-go-template";
     license = lib.licenses.mit;
-    mainProgram = "prettier-plugin-go-template";
     maintainers = with lib.maintainers; [ jukremer ];
   };
 }
