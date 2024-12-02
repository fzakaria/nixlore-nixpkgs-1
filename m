From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] remind: use gitUpdater
Date: Mon, 02 Dec 2024 05:19:20 +0000
Message-ID: <360976.patch.12c0a74afb0a@nixpkgs.nixlore.dev>
In-Reply-To: <360976@nixpkgs.nixlore.dev>
References: <360976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360976/commits/12c0a74afb0a2203db403dd3dbb6a4a7a387a014
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remind/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index b460c651b6b3..92fbbe740539 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -1,7 +1,8 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitea,
+  gitUpdater,
   tk,
   tclPackages,
   tcl,
@@ -17,9 +18,12 @@ tcl.mkTclDerivation rec {
   pname = "remind";
   version = "05.01.01";
 
-  src = fetchurl {
-    url = "https://dianne.skoll.ca/projects/remind/download/remind-${version}.tar.gz";
-    hash = "sha256-906V9QdFHKJ1+uXv9zrFz9swfeVr/kxgkgKkGsscUY0=";
+  src = fetchFromGitea {
+    domain = "git.skoll.ca";
+    owner = "Skollsoft-Public";
+    repo = "Remind";
+    rev = version;
+    hash = "sha256-2qsJIdBsIttgofjB9Zd566I95mxkO7BTwUNPe50+bEY=";
   };
 
   propagatedBuildInputs = lib.optionals withGui [
@@ -44,6 +48,8 @@ tcl.mkTclDerivation rec {
     "-DHAVE_UNSETENV"
   ]);
 
+  passthru.updateScript = gitUpdater { };
+
   meta = with lib; {
     homepage = "https://dianne.skoll.ca/projects/remind/";
     description = "Sophisticated calendar and alarm program for the console";
