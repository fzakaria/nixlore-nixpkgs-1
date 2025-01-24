From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highlight: 4.15 -> 4.15; add update script
Date: Fri, 24 Jan 2025 16:38:48 +0000
Message-ID: <376437.patch.6c657ec31938@nixpkgs.nixlore.dev>
In-Reply-To: <376437@nixpkgs.nixlore.dev>
References: <376437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376437/commits/6c657ec319389f60b42434fe7b4ded4b91f97cfa
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/saalen/highlight/-/compare/refs/tags/v4.15...v4.15
---
 pkgs/tools/text/highlight/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
index 6f6119737184..b276a5788e34 100644
--- a/pkgs/tools/text/highlight/default.nix
+++ b/pkgs/tools/text/highlight/default.nix
@@ -10,18 +10,19 @@
   swig,
   perl,
   gcc,
+  gitUpdater,
 }:
 
 let
   self = stdenv.mkDerivation rec {
     pname = "highlight";
-    version = "4.14";
+    version = "4.15";
 
     src = fetchFromGitLab {
       owner = "saalen";
       repo = "highlight";
-      rev = "v${version}";
-      hash = "sha256-UxbgYspocoy9ul2dhIhvIwqKMeWSG7vJY1df3UkgpHQ=";
+      tag = "v${version}";
+      hash = "sha256-CpbVm5Z9cKPQdOzBNOXsgrX3rfC6DTVE7xfmOAshbEs=";
     };
 
     enableParallelBuilding = true;
@@ -39,6 +40,8 @@ let
       libxcrypt
     ];
 
+    passthru.updateScript = gitUpdater { };
+
     postPatch =
       ''
         substituteInPlace src/makefile \
