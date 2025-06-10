From: "Further" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpodder: 3.11.4 -> 3.11.5
Date: Tue, 10 Jun 2025 17:36:10 +0000
Message-ID: <415639.patch.0c876aeffe44@nixpkgs.nixlore.dev>
In-Reply-To: <415639@nixpkgs.nixlore.dev>
References: <415639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415639/commits/0c876aeffe444cea4a3dcc0ec61ff158527beec9
X-GitHub-Login: ifurther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix error imp for python3.12+
Update build system
---
 pkgs/by-name/gp/gpodder/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpodder/package.nix b/pkgs/by-name/gp/gpodder/package.nix
index a508c85c7d57..e091331ac9c9 100644
--- a/pkgs/by-name/gp/gpodder/package.nix
+++ b/pkgs/by-name/gp/gpodder/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gpodder";
-  version = "3.11.4";
+  version = "3.11.5";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "gpodder";
     repo = "gpodder";
     rev = version;
-    sha256 = "kEhyV1o8VSQW9qMx6m5avj6LnJuVTONDd6msRuc8t/4=";
+    hash = "sha256-Hhk9JeHMg+FrekiNXP6Q8loCtst+FHT4EJTnh64VOhc=";
   };
 
   patches = [
@@ -31,6 +31,13 @@ python3Packages.buildPythonApplication rec {
     sed -i -re 's,^( *gpodder_dir *= *).*,\1"'"$out"'",' bin/gpodder
   '';
 
+  build-system = with python3Packages; [
+    setuptools
+    build
+    installer
+    wheel
+  ];
+
   nativeBuildInputs = [
     intltool
     wrapGAppsHook3
