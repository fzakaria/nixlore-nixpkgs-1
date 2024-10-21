From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mutmut: Simplify context
Date: Mon, 21 Oct 2024 00:57:02 +0000
Message-ID: <350120.patch.cd6b4e2606a5@nixpkgs.nixlore.dev>
In-Reply-To: <350120@nixpkgs.nixlore.dev>
References: <350120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350120/commits/cd6b4e2606a52bc6ffc15b8d8b9cbd4185e6d911
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids `with` except for when every reference is to an attribute within
that attribute set.
---
 pkgs/by-name/mu/mutmut/package.nix | 85 ++++++++++++++----------------
 1 file changed, 40 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
index f505a2c5f204..f75af0144ac5 100644
--- a/pkgs/by-name/mu/mutmut/package.nix
+++ b/pkgs/by-name/mu/mutmut/package.nix
@@ -1,50 +1,45 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  mutmut,
+  python3Packages,
   testers,
 }:
-
-let
-  self =
-    with python3.pkgs;
-    buildPythonApplication rec {
-      pname = "mutmut";
-      version = "2.2.0";
-
-      src = fetchFromGitHub {
-        repo = pname;
-        owner = "boxed";
-        rev = "refs/tags/${version}";
-        hash = "sha256-G+OL/9km2iUeZ1QCpU73CIWVWMexcs3r9RdCnAsESnY=";
-      };
-
-      postPatch = ''
-        substituteInPlace requirements.txt --replace 'junit-xml==1.8' 'junit-xml==1.9'
-      '';
-
-      disabled = pythonOlder "3.7";
-
-      doCheck = false;
-
-      propagatedBuildInputs = [
-        click
-        glob2
-        parso
-        pony
-        junit-xml
-      ];
-
-      passthru.tests.version = testers.testVersion { package = self; };
-
-      meta = with lib; {
-        description = "mutation testing system for Python, with a strong focus on ease of use";
-        mainProgram = "mutmut";
-        homepage = "https://github.com/boxed/mutmut";
-        changelog = "https://github.com/boxed/mutmut/blob/${version}/HISTORY.rst";
-        license = licenses.bsd3;
-        maintainers = with maintainers; [ synthetica ];
-      };
-    };
-in
-self
+python3Packages.buildPythonApplication rec {
+  pname = "mutmut";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "boxed";
+    rev = "refs/tags/${version}";
+    hash = "sha256-G+OL/9km2iUeZ1QCpU73CIWVWMexcs3r9RdCnAsESnY=";
+  };
+
+  postPatch = ''
+    substituteInPlace requirements.txt --replace 'junit-xml==1.8' 'junit-xml==1.9'
+  '';
+
+  disabled = python3Packages.pythonOlder "3.7";
+
+  doCheck = false;
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    glob2
+    parso
+    pony
+    junit-xml
+  ];
+
+  passthru.tests.version = testers.testVersion { package = mutmut; };
+
+  meta = with lib; {
+    description = "mutation testing system for Python, with a strong focus on ease of use";
+    mainProgram = "mutmut";
+    homepage = "https://github.com/boxed/mutmut";
+    changelog = "https://github.com/boxed/mutmut/blob/${version}/HISTORY.rst";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ synthetica ];
+  };
+}
