From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] targetcli: 2.1.58 -> 3.0.1
Date: Fri, 14 Mar 2025 16:52:11 +0000
Message-ID: <389871.patch.32c6c9048edd@nixpkgs.nixlore.dev>
In-Reply-To: <389871@nixpkgs.nixlore.dev>
References: <389871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389871/commits/32c6c9048edd80d8fa30b6d8cf55bd2a0bbb9e11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-iscsi/targetcli-fb/compare/v2.1.58...v3.0.1
---
 pkgs/by-name/ta/targetcli/package.nix | 28 +++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/targetcli/package.nix b/pkgs/by-name/ta/targetcli/package.nix
index de02714be0ac..d34ab31b9d3a 100644
--- a/pkgs/by-name/ta/targetcli/package.nix
+++ b/pkgs/by-name/ta/targetcli/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   nixosTests,
   wrapGAppsNoGuiHook,
@@ -8,24 +8,30 @@
   glib,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "targetcli";
-  version = "2.1.58";
+  version = "3.0.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
-    repo = "${pname}-fb";
-    rev = "v${version}";
-    hash = "sha256-9QYo7jGk9iWr26j0qPQCqYsJ+vLXAsO4Xs7+7VT9/yc=";
+    repo = "targetcli-fb";
+    tag = "v${version}";
+    hash = "sha256-jRujBgUdeJY8ekVBDscitajDhYohlx/BS4wn+jFkZSg=";
   };
 
+  build-system = with python3Packages; [
+    hatch-vcs
+    hatchling
+  ];
+
   nativeBuildInputs = [
     wrapGAppsNoGuiHook
     gobject-introspection
   ];
   buildInputs = [ glib ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3Packages; [
     configshell
     rtslib-fb
     pygobject3
@@ -40,11 +46,13 @@ python3.pkgs.buildPythonApplication rec {
     inherit (nixosTests) iscsi-root;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Command shell for managing the Linux LIO kernel target";
     homepage = "https://github.com/open-iscsi/targetcli-fb";
-    license = licenses.asl20;
+    changelog = "https://github.com/open-iscsi/targetcli-fb/releases/tag/v${version}";
+    license = lib.licenses.asl20;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
+    mainProgram = "targetcli";
   };
 }
