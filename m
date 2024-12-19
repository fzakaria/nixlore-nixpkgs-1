From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] inkscape-extensions.inkstitch: add implicit dependencies in build
Date: Thu, 19 Dec 2024 18:19:55 +0000
Message-ID: <366606.patch.3773a1f21685@nixpkgs.nixlore.dev>
In-Reply-To: <366606@nixpkgs.nixlore.dev>
References: <366606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366606/commits/3773a1f21685f4abbda3b886149dd76a95896591
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inkstitch assumes its runtime python environment to be present during
build, so provide it.
---
 .../inkscape/extensions/inkstitch/default.nix | 53 +++++++++----------
 1 file changed, 26 insertions(+), 27 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
index c6e2b023480c..5b55b6f76f3e 100644
--- a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
@@ -6,23 +6,6 @@
 }:
 let
   version = "3.1.0";
-in
-python3.pkgs.buildPythonApplication rec {
-  pname = "inkstitch";
-  inherit version;
-  pyproject = false; # Uses a Makefile (yikes)
-
-  src = fetchFromGitHub {
-    owner = "inkstitch";
-    repo = "inkstitch";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-CGhJsDRhElgemNv2BXqZr6Vi5EyBArFak7Duz545ivY=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-  ];
-
   dependencies =
     with python3.pkgs;
     [
@@ -47,6 +30,26 @@ python3.pkgs.buildPythonApplication rec {
     ]
     # Inkstitch uses the builtin tomllib instead when Python >=3.11
     ++ lib.optional (pythonOlder "3.11") tomli;
+  pyEnv = python3.withPackages (_: dependencies);
+in
+python3.pkgs.buildPythonApplication {
+  pname = "inkstitch";
+  inherit version;
+  pyproject = false; # Uses a Makefile (yikes)
+
+  src = fetchFromGitHub {
+    owner = "inkstitch";
+    repo = "inkstitch";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-CGhJsDRhElgemNv2BXqZr6Vi5EyBArFak7Duz545ivY=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pyEnv
+  ];
+
+  inherit dependencies;
 
   makeFlags = [ "manual" ];
 
@@ -64,16 +67,12 @@ python3.pkgs.buildPythonApplication rec {
     ./0002-plugin-invocation-use-python-script-as-entrypoint.patch
   ];
 
-  postPatch =
-    let
-      pyEnv = python3.withPackages (_: dependencies);
-    in
-    ''
-      # Add shebang with python dependencies
-      substituteInPlace lib/inx/utils.py --replace-fail ' interpreter="python"' ""
-      sed -i -e '1i#!${pyEnv.interpreter}' inkstitch.py
-      chmod a+x inkstitch.py
-    '';
+  postPatch = ''
+    # Add shebang with python dependencies
+    substituteInPlace lib/inx/utils.py --replace-fail ' interpreter="python"' ""
+    sed -i -e '1i#!${pyEnv.interpreter}' inkstitch.py
+    chmod a+x inkstitch.py
+  '';
 
   nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
