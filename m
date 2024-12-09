From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.ufoprocessor: 1.9.0 -> 1.13.3
Date: Mon, 09 Dec 2024 13:38:56 +0000
Message-ID: <363578.patch.564919392a08@nixpkgs.nixlore.dev>
In-Reply-To: <363578@nixpkgs.nixlore.dev>
References: <363578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363578/commits/564919392a0818737c5333b6262f969c30674b53
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ufoprocessor/default.nix   | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/ufoprocessor/default.nix b/pkgs/development/python-modules/ufoprocessor/default.nix
index fb0ac0e1fd8e..123ba62afdfd 100644
--- a/pkgs/development/python-modules/ufoprocessor/default.nix
+++ b/pkgs/development/python-modules/ufoprocessor/default.nix
@@ -14,32 +14,32 @@
 
 buildPythonPackage rec {
   pname = "ufoprocessor";
-  version = "1.9.0";
+  version = "1.13.3";
+  pyproject = true;
 
   src = fetchPypi {
-    pname = "ufoProcessor";
-    inherit version;
-    sha256 = "0ns11aamgavgsfj8qf5kq7dvzmgl0mhr1cbych2f075ipfdvva5s";
-    extension = "zip";
+    inherit pname version;
+    sha256 = "1187g7xs6z8i2hzfkqhfd59qsdvzydqnmwhaz71nsi1zf5bw59gw";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
-    defcon
-    lxml
-    fonttools
-    fs
-    fontmath
-    fontparts
-    mutatormath
-  ];
+  dependencies =
+    [
+      defcon
+      fontmath
+      fontparts
+      fonttools
+      mutatormath
+    ]
+    ++ defcon.optional-dependencies.lxml
+    ++ fonttools.optional-dependencies.lxml
+    ++ fonttools.optional-dependencies.ufo;
 
   checkPhase = ''
     runHook preCheck
     for t in Tests/*.py; do
-      # https://github.com/LettError/ufoProcessor/issues/32
-      [[ "$(basename "$t")" = "tests_fp.py" ]] || python "$t"
+      python "$t"
     done
     runHook postCheck
   '';
