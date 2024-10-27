From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apply fixes suggested on the PR
Date: Sun, 27 Oct 2024 22:28:41 +0000
Message-ID: <351767.patch.af4690bdf09e@nixpkgs.nixlore.dev>
In-Reply-To: <351767@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767/commits/af4690bdf09e459f0390146fb0a83384974a16d1
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elm/packages/elm-review/default.nix          | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-review/default.nix b/pkgs/development/compilers/elm/packages/elm-review/default.nix
index fd226f0009fa..63acdc092312 100644
--- a/pkgs/development/compilers/elm/packages/elm-review/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-review/default.nix
@@ -1,6 +1,7 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
 }:
 
 buildNpmPackage rec {
@@ -17,7 +18,7 @@ buildNpmPackage rec {
   npmDepsHash = "sha256-suNOrGhHoAopBnIar8+HNUk4xwDtFq1gj3GvN2tD5l0=";
 
   postPatch = ''
-    sed -i '/elm-tooling install/d' package.json
+    sed -i "s/elm-tooling install/echo 'skipping elm-tooling install'/g" package.json
   '';
 
   dontNpmBuild = true;
@@ -26,8 +27,11 @@ buildNpmPackage rec {
     changelog = "https://github.com/jfmengels/node-elm-review/blob/v${src.rev}/CHANGELOG.md";
     description = "Analyzes Elm projects, to help find mistakes before your users find them";
     mainProgram = "elm-review";
-    homepage = "https://package.elm-lang.org/packages/jfmengels/elm-review/${version}";
+    homepage = "https://github.com/jfmengels/node-elm-review";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ turbomack zupo ];
+    maintainers = with lib.maintainers; [
+      turbomack
+      zupo
+    ];
   };
 }
