From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-cpufreq: getent in propagatedBuildInputs
Date: Tue, 22 Oct 2024 16:15:10 +0000
Message-ID: <350511.patch.ec876e54f8f0@nixpkgs.nixlore.dev>
In-Reply-To: <350511@nixpkgs.nixlore.dev>
References: <350511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350511/commits/ec876e54f8f007f0e42e567e35ac010acc0e951f
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The auto-cpufreq daemon leverage getent to locate the users homedir.
---
 pkgs/by-name/au/auto-cpufreq/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/au/auto-cpufreq/package.nix b/pkgs/by-name/au/auto-cpufreq/package.nix
index 3a87f2ac0cbe..15db7faa4089 100644
--- a/pkgs/by-name/au/auto-cpufreq/package.nix
+++ b/pkgs/by-name/au/auto-cpufreq/package.nix
@@ -6,6 +6,7 @@
   gobject-introspection,
   wrapGAppsHook3,
   gtk3,
+  getent,
 }:
 python3Packages.buildPythonPackage rec {
   pname = "auto-cpufreq";
@@ -29,15 +30,18 @@ python3Packages.buildPythonPackage rec {
     python3Packages.poetry-core
   ];
 
-  propagatedBuildInputs = with python3Packages; [
-    click
-    distro
-    psutil
-    pygobject3
-    poetry-dynamic-versioning
-    setuptools
-    pyinotify
-  ];
+  propagatedBuildInputs =
+    with python3Packages;
+    [
+      click
+      distro
+      psutil
+      pygobject3
+      poetry-dynamic-versioning
+      setuptools
+      pyinotify
+    ]
+    ++ [ getent ];
 
   doCheck = false;
   pythonImportsCheck = [ "auto_cpufreq" ];
