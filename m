From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rednotebook: switch to pypa builder
Date: Sat, 28 Sep 2024 09:51:02 +0000
Message-ID: <345062.patch.8db65504e6d0@nixpkgs.nixlore.dev>
In-Reply-To: <345062@nixpkgs.nixlore.dev>
References: <345062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345062/commits/8db65504e6d09c3026008a68d334ca94ac995ae0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rednotebook/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/rednotebook/default.nix b/pkgs/applications/editors/rednotebook/default.nix
index 93dde1f02297..679cde8b5037 100644
--- a/pkgs/applications/editors/rednotebook/default.nix
+++ b/pkgs/applications/editors/rednotebook/default.nix
@@ -1,11 +1,12 @@
 { lib, buildPythonApplication, fetchFromGitHub
 , gdk-pixbuf, glib, gobject-introspection, gtk3, gtksourceview, pango, webkitgtk
-, pygobject3, pyyaml
+, pygobject3, pyyaml, setuptools
 }:
 
 buildPythonApplication rec {
   pname = "rednotebook";
   version = "2.35";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jendrikseipp";
@@ -19,6 +20,8 @@ buildPythonApplication rec {
 
   nativeBuildInputs = [ gobject-introspection ];
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     gdk-pixbuf glib gtk3 gtksourceview pango webkitgtk
     pygobject3 pyyaml
@@ -30,6 +33,8 @@ buildPythonApplication rec {
     "--suffix XDG_DATA_DIRS : $XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
   ];
 
+  pythonImportsCheck = [ "rednotebook" ];
+
   meta = with lib; {
     homepage = "https://rednotebook.sourceforge.io/";
     changelog = "https://github.com/jendrikseipp/rednotebook/blob/v${version}/CHANGELOG.md";
