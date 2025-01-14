From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cruft: 2.15.0 -> 2.16.0
Date: Tue, 14 Jan 2025 15:47:40 +0000
Message-ID: <373763.patch.1f9a92d204bb@nixpkgs.nixlore.dev>
In-Reply-To: <373763@nixpkgs.nixlore.dev>
References: <373763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373763/commits/1f9a92d204bb616efd3638021abcf26871d7ced6
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cruft/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/cr/cruft/package.nix b/pkgs/by-name/cr/cruft/package.nix
index 496afcc4939d..fb64c38e861b 100644
--- a/pkgs/by-name/cr/cruft/package.nix
+++ b/pkgs/by-name/cr/cruft/package.nix
@@ -5,30 +5,38 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "cruft";
-  version = "2.15.0";
+  version = "2.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cruft";
     repo = "cruft";
-    rev = version;
-    hash = "sha256-qIVyNMoI3LsoOV/6XPa60Y1vTRvkezesF7wF9WVSLGk=";
+    tag = version;
+    hash = "sha256-hUucSfgDBlT5jVk/oF8JjbcYhjHgkprfGRwsSNfgjfg=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.0"' 'version = "${version}"'
+  '';
+
   build-system = with python3Packages; [
-    poetry-core
+    hatchling
   ];
 
   nativeCheckInputs = with python3Packages; [
     pytest7CheckHook
   ];
 
-  dependencies = with python3Packages; [
-    click
-    cookiecutter
-    gitpython
-    typer
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      click
+      cookiecutter
+      gitpython
+      typer
+    ]
+    ++ lib.optional (pythonOlder "3.11") python3Packages.toml;
 
   pythonImportsCheck = "cruft";
 
