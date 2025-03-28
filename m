From: "MarkTanui" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omnom: 0-unstable-2024-11-20 -> 0.3.0
Date: Fri, 28 Mar 2025 13:40:40 +0000
Message-ID: <394006.patch.8b14e3d4b411@nixpkgs.nixlore.dev>
In-Reply-To: <394006@nixpkgs.nixlore.dev>
References: <394006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394006/commits/8b14e3d4b411fa52f37d974ad4706963c8413177
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnom/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index 0b651a6451cf..4de4ee677f66 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   makeWrapper,
 
   # for addons
@@ -9,20 +10,22 @@
   zip,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "omnom";
-  version = "0-unstable-2024-11-20";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "asciimoo";
     repo = "omnom";
-    rev = "dbf40c9c50b74335286faea7c5070bba11dced83";
-    hash = "sha256-dl0jfFwn+Fd8/aQNhXFNEoDIMgMia2MHZntp0EKhimg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2D+hEOlyjCJQKnLBBO1cXeqTS/QUWraPWPtI8pCf9KM=";
     fetchSubmodules = true;
   };
 
   vendorHash = "sha256-dsS5w8JXIwkneWScOFzLSDiXq+clgK+RdYiMw0+FnvY=";
 
+  passthru.updateScript = nix-update-script { };
+
   patches = [ ./0001-fix-minimal-go-version.patch ];
 
   nativeBuildInputs = [ makeWrapper ];
@@ -36,10 +39,10 @@ buildGoModule rec {
     let
       omnom-addons = buildNpmPackage {
         pname = "omnom-addons";
-        inherit version src;
+        inherit (finalAttrs) version src;
 
         npmDepsHash = "sha256-sUn5IvcHWJ/yaqeGz9SGvGx9HHAlrcnS0lJxIxUVS6M=";
-        sourceRoot = "${src.name}/ext";
+        sourceRoot = "${finalAttrs.src.name}/ext";
         npmPackFlags = [ "--ignore-scripts" ];
 
         nativeBuildInputs = [ zip ];
@@ -81,4 +84,4 @@ buildGoModule rec {
     maintainers = lib.teams.ngi.members;
     mainProgram = "omnom";
   };
-}
+})
