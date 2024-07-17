From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-graphs: 1.7.2 -> 1.8.1
Date: Wed, 17 Jul 2024 07:53:50 +0000
Message-ID: <327851.patch.52804c5bb0c3@nixpkgs.nixlore.dev>
In-Reply-To: <327851@nixpkgs.nixlore.dev>
References: <327851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327851/commits/52804c5bb0c39f816d52f83f20be698d49ebf068
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-graphs/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-graphs/package.nix b/pkgs/by-name/gn/gnome-graphs/package.nix
index 3842655583bd..46f9de8f34ca 100644
--- a/pkgs/by-name/gn/gnome-graphs/package.nix
+++ b/pkgs/by-name/gn/gnome-graphs/package.nix
@@ -7,15 +7,17 @@
 , pkg-config
 , gobject-introspection
 , blueprint-compiler
+, itstool
 , wrapGAppsHook4
 , desktop-file-utils
 , shared-mime-info
 , libadwaita
+, libgee
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "gnome-graphs";
-  version = "1.7.2";
+  version = "1.8.1";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -23,7 +25,7 @@ python3Packages.buildPythonApplication rec {
     owner = "World";
     repo = "Graphs";
     rev = "v${version}";
-    hash = "sha256-CgCLOkKrMEN0Jnib5NZyVa+s3ico2ANt0ALGa4we3Ak=";
+    hash = "sha256-ae6lyyr3vvENyn1kKc8Va4I++7B0rdURwjEpA9klLGg=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +35,7 @@ python3Packages.buildPythonApplication rec {
     pkg-config
     gobject-introspection
     blueprint-compiler
+    itstool
     wrapGAppsHook4
     desktop-file-utils
     shared-mime-info
@@ -40,9 +43,10 @@ python3Packages.buildPythonApplication rec {
 
   buildInputs = [
     libadwaita
+    libgee
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     pygobject3
     numpy
     numexpr
