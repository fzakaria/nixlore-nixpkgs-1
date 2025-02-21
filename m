From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setools: refactor
Date: Fri, 21 Feb 2025 10:15:31 +0000
Message-ID: <383882.patch.6c9e33016810@nixpkgs.nixlore.dev>
In-Reply-To: <383882@nixpkgs.nixlore.dev>
References: <383882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383882/commits/6c9e33016810d7c8bd291d393b147a8a3c213f5c
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setools/package.nix | 45 ++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/se/setools/package.nix b/pkgs/by-name/se/setools/package.nix
index 47cd6fcbcc19..d00a1b9789f9 100644
--- a/pkgs/by-name/se/setools/package.nix
+++ b/pkgs/by-name/se/setools/package.nix
@@ -1,16 +1,17 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
   libsepol,
   libselinux,
   checkpolicy,
   withGraphics ? false,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "setools";
   version = "4.5.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SELinuxProject";
@@ -19,25 +20,32 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-/6dOzSz2Do4d6TSS50fuak0CysoQ532zJ0bJ532BUCE=";
   };
 
-  nativeBuildInputs = [ python3.pkgs.cython ];
+  build-system = with python3Packages; [
+    cython
+    setuptools
+  ];
+
   buildInputs = [ libsepol ];
-  propagatedBuildInputs =
-    with python3.pkgs;
+
+  dependencies =
+    with python3Packages;
     [
-      enum34
       libselinux
-      networkx
       setuptools
     ]
     ++ lib.optionals withGraphics [ pyqt5 ];
 
+  optional-dependencies = {
+    analysis = with python3Packages; [
+      networkx
+      pygraphviz
+    ];
+  };
+
   nativeCheckInputs = [
-    python3.pkgs.tox
+    python3Packages.tox
     checkpolicy
   ];
-  preCheck = ''
-    export CHECKPOLICY=${checkpolicy}/bin/checkpolicy
-  '';
 
   setupPyBuildFlags = [ "-i" ];
 
@@ -45,10 +53,19 @@ python3.pkgs.buildPythonApplication rec {
     export SEPOL="${lib.getLib libsepol}/lib/libsepol.a"
   '';
 
-  meta = with lib; {
+  preCheck = ''
+    export CHECKPOLICY=${lib.getExe checkpolicy}
+  '';
+
+  meta = {
     description = "SELinux Policy Analysis Tools";
     homepage = "https://github.com/SELinuxProject/setools";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
+    changelog = "https://github.com/SELinuxProject/setools/blob/${version}/ChangeLog";
+    license = with lib.licenses; [
+      gpl2Only
+      lgpl21Plus
+    ];
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
   };
 }
