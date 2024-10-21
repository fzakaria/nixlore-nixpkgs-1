From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mutmut: Format with nixfmt-rfc-style
Date: Mon, 21 Oct 2024 00:57:00 +0000
Message-ID: <350120.patch.a707a2b221f0@nixpkgs.nixlore.dev>
In-Reply-To: <350120@nixpkgs.nixlore.dev>
References: <350120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350120/commits/a707a2b221f0becfbb9561b8a4b10c37541813eb
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutmut/package.nix | 85 +++++++++++++++++-------------
 1 file changed, 48 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
index 3d9c8078060c..af9ac958e7f1 100644
--- a/pkgs/by-name/mu/mutmut/package.nix
+++ b/pkgs/by-name/mu/mutmut/package.nix
@@ -1,39 +1,50 @@
-{ lib
-, fetchFromGitHub
-, python3
-, testers
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  testers,
 }:
 
-let self = with python3.pkgs; buildPythonApplication rec {
-  pname = "mutmut";
-  version = "2.2.0";
-
-  src = fetchFromGitHub {
-    repo = pname;
-    owner = "boxed";
-    rev = version;
-    hash = "sha256-G+OL/9km2iUeZ1QCpU73CIWVWMexcs3r9RdCnAsESnY=";
-  };
-
-  postPatch = ''
-    substituteInPlace requirements.txt --replace 'junit-xml==1.8' 'junit-xml==1.9'
-  '';
-
-  disabled = pythonOlder "3.7";
-
-  doCheck = false;
-
-  propagatedBuildInputs = [ click glob2 parso pony junit-xml ];
-
-  passthru.tests.version = testers.testVersion { package = self; };
-
-  meta = with lib; {
-    description = "mutation testing system for Python, with a strong focus on ease of use";
-    mainProgram = "mutmut";
-    homepage = "https://github.com/boxed/mutmut";
-    changelog = "https://github.com/boxed/mutmut/blob/${version}/HISTORY.rst";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ synthetica ];
-  };
-};
-in self
+let
+  self =
+    with python3.pkgs;
+    buildPythonApplication rec {
+      pname = "mutmut";
+      version = "2.2.0";
+
+      src = fetchFromGitHub {
+        repo = pname;
+        owner = "boxed";
+        rev = version;
+        hash = "sha256-G+OL/9km2iUeZ1QCpU73CIWVWMexcs3r9RdCnAsESnY=";
+      };
+
+      postPatch = ''
+        substituteInPlace requirements.txt --replace 'junit-xml==1.8' 'junit-xml==1.9'
+      '';
+
+      disabled = pythonOlder "3.7";
+
+      doCheck = false;
+
+      propagatedBuildInputs = [
+        click
+        glob2
+        parso
+        pony
+        junit-xml
+      ];
+
+      passthru.tests.version = testers.testVersion { package = self; };
+
+      meta = with lib; {
+        description = "mutation testing system for Python, with a strong focus on ease of use";
+        mainProgram = "mutmut";
+        homepage = "https://github.com/boxed/mutmut";
+        changelog = "https://github.com/boxed/mutmut/blob/${version}/HISTORY.rst";
+        license = licenses.bsd3;
+        maintainers = with maintainers; [ synthetica ];
+      };
+    };
+in
+self
