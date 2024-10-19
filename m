From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setools: refactor
Date: Sat, 19 Oct 2024 09:34:02 +0000
Message-ID: <349733.patch.70cdd3571077@nixpkgs.nixlore.dev>
In-Reply-To: <349733@nixpkgs.nixlore.dev>
References: <349733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349733/commits/70cdd3571077576886b3505b073364b0094681c0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/setools/default.nix | 54 +++++++++++++++++-----
 1 file changed, 43 insertions(+), 11 deletions(-)

diff --git a/pkgs/os-specific/linux/setools/default.nix b/pkgs/os-specific/linux/setools/default.nix
index 7442815f3a7d..0f20bc9c3fb4 100644
--- a/pkgs/os-specific/linux/setools/default.nix
+++ b/pkgs/os-specific/linux/setools/default.nix
@@ -1,28 +1,51 @@
-{ lib, fetchFromGitHub, python3
-, libsepol, libselinux, checkpolicy
-, withGraphics ? false
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  libsepol,
+  libselinux,
+  checkpolicy,
+  withGraphics ? false,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "setools";
   version = "4.5.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SELinuxProject";
-    repo = pname;
+    repo = "setools";
     rev = "refs/tags/${version}";
     hash = "sha256-/6dOzSz2Do4d6TSS50fuak0CysoQ532zJ0bJ532BUCE=";
   };
 
-  nativeBuildInputs = [ python3.pkgs.cython ];
+  build-system = with python3.pkgs; [
+    cython
+    setuptools
+  ];
+
   buildInputs = [ libsepol ];
-  propagatedBuildInputs = with python3.pkgs; [ enum34 libselinux networkx setuptools ]
+
+  dependencies =
+    with python3.pkgs;
+    [
+      libselinux
+      setuptools
+    ]
     ++ lib.optionals withGraphics [ pyqt5 ];
 
-  nativeCheckInputs = [ python3.pkgs.tox checkpolicy ];
-  preCheck = ''
-    export CHECKPOLICY=${checkpolicy}/bin/checkpolicy
-  '';
+  optional-dependencies = {
+    analysis = with python3.pkgs; [
+      networkx
+      pygraphviz
+    ];
+  };
+
+  nativeCheckInputs = [
+    python3.pkgs.tox
+    checkpolicy
+  ];
 
   setupPyBuildFlags = [ "-i" ];
 
@@ -30,10 +53,19 @@ python3.pkgs.buildPythonApplication rec {
     export SEPOL="${lib.getLib libsepol}/lib/libsepol.a"
   '';
 
+  preCheck = ''
+    export CHECKPOLICY=${checkpolicy}/bin/checkpolicy
+  '';
+
   meta = with lib; {
     description = "SELinux Policy Analysis Tools";
     homepage = "https://github.com/SELinuxProject/setools";
-    license = licenses.gpl2Only;
+    changelog = "https://github.com/SELinuxProject/setools/blob/${version}/ChangeLog";
+    license = with licenses; [
+      gpl2Only
+      lgpl21Plus
+    ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
