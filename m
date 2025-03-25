From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] auto-cpufreq: cleanup derivation
Date: Tue, 25 Mar 2025 13:54:11 +0000
Message-ID: <393082.patch.35ea3bdad05b@nixpkgs.nixlore.dev>
In-Reply-To: <393082@nixpkgs.nixlore.dev>
References: <393082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393082/commits/35ea3bdad05b4d6352425f9867ff352b5ded50a9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-cpufreq/package.nix | 28 ++++++++++++------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/au/auto-cpufreq/package.nix b/pkgs/by-name/au/auto-cpufreq/package.nix
index 58415c880403..0c7c87b4ee1a 100644
--- a/pkgs/by-name/au/auto-cpufreq/package.nix
+++ b/pkgs/by-name/au/auto-cpufreq/package.nix
@@ -12,7 +12,8 @@
 python3Packages.buildPythonPackage rec {
   pname = "auto-cpufreq";
   version = "2.5.0";
-  format = "pyproject";
+
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AdnanHodzic";
@@ -21,28 +22,27 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-iDvgL5dQerQnu2ERKAWGvWppG7cQ/0uKEfVY93ItvO4=";
   };
 
+  build-system = [ python3Packages.poetry-core ];
+
   nativeBuildInputs = [
     gobject-introspection
     wrapGAppsHook3
   ];
 
   buildInputs = [
+    getent
     gtk3
-    python3Packages.poetry-core
   ];
 
-  propagatedBuildInputs =
-    with python3Packages;
-    [
-      click
-      distro
-      psutil
-      pygobject3
-      poetry-dynamic-versioning
-      setuptools
-      pyinotify
-    ]
-    ++ [ getent ];
+  dependencies = with python3Packages; [
+    click
+    distro
+    psutil
+    pygobject3
+    poetry-dynamic-versioning
+    setuptools
+    pyinotify
+  ];
 
   doCheck = false;
   pythonImportsCheck = [ "auto_cpufreq" ];
