From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-fprintd: add gapps wrapper
Date: Thu, 18 Jul 2024 16:57:42 +0000
Message-ID: <328222.patch.ede95f650202@nixpkgs.nixlore.dev>
In-Reply-To: <328222@nixpkgs.nixlore.dev>
References: <328222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328222/commits/ede95f6502024357258822def720bda9240fb416
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2b5a6f021e304de84401c1cc548d26e3d50c932a)
---
 pkgs/by-name/op/open-fprintd/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-fprintd/package.nix b/pkgs/by-name/op/open-fprintd/package.nix
index b8c8b765d550..45aac839e399 100644
--- a/pkgs/by-name/op/open-fprintd/package.nix
+++ b/pkgs/by-name/op/open-fprintd/package.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3Packages }:
+{ lib, fetchFromGitHub, python3Packages, gobject-introspection, wrapGAppsNoGuiHook }:
 
 python3Packages.buildPythonPackage rec {
   pname = "open-fprintd";
@@ -11,6 +11,8 @@ python3Packages.buildPythonPackage rec {
     sha256 = "sha256-uVFuwtsmR/9epoqot3lJ/5v5OuJjuRjL7FJF7oXNDzU=";
   };
 
+  nativeBuildInputs = [ wrapGAppsNoGuiHook gobject-introspection ];
+
   propagatedBuildInputs = with python3Packages; [ dbus-python pygobject3 ];
 
   checkInputs = with python3Packages; [ dbus-python ];
@@ -30,6 +32,9 @@ python3Packages.buildPythonPackage rec {
       --replace /usr/lib/open-fprintd "$out/lib/open-fprintd"
   '';
 
+  dontWrapGApps = true;
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
   postFixup = ''
     wrapPythonProgramsIn "$out/lib/open-fprintd" "$out $pythonPath"
   '';
