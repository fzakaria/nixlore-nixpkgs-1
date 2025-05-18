From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dput-ng: 1.42 -> 1.43
Date: Sun, 18 May 2025 00:09:22 +0000
Message-ID: <408207.patch.d63f498cffc5@nixpkgs.nixlore.dev>
In-Reply-To: <408207@nixpkgs.nixlore.dev>
References: <408207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408207/commits/d63f498cffc58c979417080d907ea967b0a08921
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dput-ng/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dp/dput-ng/package.nix b/pkgs/by-name/dp/dput-ng/package.nix
index ec8978f63f7d..c73978a3f496 100644
--- a/pkgs/by-name/dp/dput-ng/package.nix
+++ b/pkgs/by-name/dp/dput-ng/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
 }:
 let
-  version = "1.42";
+  version = "1.43";
 in
 python3.pkgs.buildPythonApplication {
   pname = "dput-ng";
@@ -17,7 +17,7 @@ python3.pkgs.buildPythonApplication {
     owner = "debian";
     repo = "dput-ng";
     tag = "debian/${version}";
-    hash = "sha256-v1Q2vPQcghHZXSxnbjZ/0wFVNj1ApKFduUkEhBea1hI=";
+    hash = "sha256-zrH4h4C4y3oTiOXsidFv/rIJNzCdV2lqzNEg0SOkX4w=";
   };
 
   build-system = with python3.pkgs; [
@@ -46,7 +46,13 @@ python3.pkgs.buildPythonApplication {
   # Requires running dpkg
   disabledTestPaths = [ "tests/test_upload.py" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # Debian's tagging scheme is the bane of my existence.
+    # Essentially: all tags from 1.40 onwards start with `debian/`,
+    # then the version, and then an optional suffix (usually reserved for backports).
+    # We want to ignore the backport versions, and strip the `debian/` prefix.
+    extraArgs = [ "--version-regex=(?:debian\/)?(\d+(?:\.\d+)*)(?:[_\+].*)?" ];
+  };
 
   meta = {
     description = "Next-generation Debian package upload tool";
