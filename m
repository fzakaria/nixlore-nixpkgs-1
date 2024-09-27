From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.sasmodels: refactor inputs
Date: Fri, 27 Sep 2024 02:54:28 +0000
Message-ID: <344781.patch.4a9f452e171c@nixpkgs.nixlore.dev>
In-Reply-To: <344781@nixpkgs.nixlore.dev>
References: <344781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344781/commits/4a9f452e171c379c4225af6186d80574a1dba98a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sasmodels/default.nix      | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/sasmodels/default.nix b/pkgs/development/python-modules/sasmodels/default.nix
index cfde1753b645..5443545d5af5 100644
--- a/pkgs/development/python-modules/sasmodels/default.nix
+++ b/pkgs/development/python-modules/sasmodels/default.nix
@@ -3,13 +3,15 @@
   fetchFromGitHub,
   buildPythonPackage,
   setuptools,
-  pytest,
+  pytestCheckHook,
   numpy,
   scipy,
-  matplotlib,
+  bumps,
   docutils,
-  pyopencl,
+  matplotlib,
   opencl-headers,
+  pycuda,
+  pyopencl,
   pythonOlder,
 }:
 
@@ -32,19 +34,26 @@ buildPythonPackage rec {
   buildInputs = [ opencl-headers ];
 
   dependencies = [
-    docutils
-    matplotlib
     numpy
     scipy
-    pyopencl
   ];
 
-  # Note: the 1.0.5 release should be compatible with pytest6, so this can
-  # be set back to 'pytest' at that point
-  nativeCheckInputs = [ pytest ];
+  optional-dependencies = {
+    full = [
+      docutils
+      bumps
+      matplotlib
+      # columnize
+    ];
+    server = [ bumps ];
+    opencl = [ pyopencl ];
+    cuda = [ pycuda ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.full;
 
-  checkPhase = ''
-    HOME=$(mktemp -d) py.test -c ./pytest.ini
+  preCheck = ''
+    export HOME=$TMPDIR
   '';
 
   pythonImportsCheck = [ "sasmodels" ];
