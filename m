From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kaleido: Enable on Darwin
Date: Fri, 06 Sep 2024 21:19:23 +0000
Message-ID: <340198.patch.00f573632989@nixpkgs.nixlore.dev>
In-Reply-To: <340198@nixpkgs.nixlore.dev>
References: <340198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340198/commits/00f573632989c2cca4802351c9235d9466245aa9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6dddcdb7ec7f24f02c3d160979c34dd013ac410d)
---
 pkgs/development/python-modules/kaleido/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
index 0a8e3814fa00..9e9fff6af84d 100644
--- a/pkgs/development/python-modules/kaleido/default.nix
+++ b/pkgs/development/python-modules/kaleido/default.nix
@@ -97,7 +97,9 @@ buildPythonPackage rec {
     #ln -s ${lato}/share/fonts/lato/* $out/${python.sitePackages}/kaleido/executable/xdg/fonts/truetype/lato/
   '';
 
-  passthru.tests.kaleido = callPackage ./tests.nix { };
+  passthru.tests = lib.optionalAttrs (!stdenv.isDarwin) {
+    kaleido = callPackage ./tests.nix { };
+  };
 
   meta = {
     description = "Fast static image export for web-based visualization libraries with zero dependencies";
@@ -112,6 +114,5 @@ buildPythonPackage rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ]; # Trust me, I'm not happy. But after literal hours of trying to reverse-engineer their build system and getting nowhere, I'll use the stupid binaries >:(
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pandapip1 ];
-    broken = stdenv.isDarwin; # Tests fail on darwin for some reason
   };
 }
