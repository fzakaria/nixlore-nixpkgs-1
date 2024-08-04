From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.breathe: modernize
Date: Sun, 04 Aug 2024 10:24:25 +0000
Message-ID: <332204.patch.5dee280b3d58@nixpkgs.nixlore.dev>
In-Reply-To: <332204@nixpkgs.nixlore.dev>
References: <332204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332204/commits/5dee280b3d58edcca363e1297176256a79e33c7c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/breathe/default.nix        | 41 ++++++++++---------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/breathe/default.nix b/pkgs/development/python-modules/breathe/default.nix
index 2281fbe3b314..4564364bfe5e 100644
--- a/pkgs/development/python-modules/breathe/default.nix
+++ b/pkgs/development/python-modules/breathe/default.nix
@@ -2,54 +2,57 @@
   lib,
   buildPythonPackage,
   defusedxml,
-  docutils,
   fetchFromGitHub,
   fetchpatch,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   sphinx,
 }:
 
 buildPythonPackage rec {
   pname = "breathe";
   version = "4.35.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
-    owner = "michaeljones";
-    repo = pname;
+    owner = "breathe-doc";
+    repo = "breathe";
     rev = "refs/tags/v${version}";
     hash = "sha256-LJXvtScyWRL8zfj877bJ4xuIbLV9IN3Sn9KPUTLMjMI=";
   };
 
   patches = [
+    # sphinx 7.2 support https://github.com/breathe-doc/breathe/pull/964
     (fetchpatch {
-      # sphinx 7.2 support https://github.com/breathe-doc/breathe/pull/956
-      name = "breathe-sphinx7.2-support.patch";
-      url = "https://github.com/breathe-doc/breathe/commit/46abd77157a2a57e81586e4f8765ae8f1a09d167.patch";
-      hash = "sha256-zGFO/Ndk/9Yv2dbo8fpEoB/vchZP5vRceoC1E3sUny8=";
+      url = "https://github.com/breathe-doc/breathe/commit/caa8dc45222b35d360c24bf36835a7d8e6d86df2.patch";
+      hash = "sha256-wWe4x4WwZTrDhNZAF7mhfHHNEjd+Kp4YXghL+DPa10w=";
+    })
+    # sphinx 7.2 support https://github.com/breathe-doc/breathe/pull/976
+    (fetchpatch {
+      url = "https://github.com/breathe-doc/breathe/commit/09c856bf72de41e82582f31855e916295ba6d382.patch";
+      hash = "sha256-vU3DUrj4Jj4AUolFFtWmaLMf9RG7TmKqJe5sCwwRjPI=";
     })
   ];
 
-  propagatedBuildInputs = [
-    docutils
-    sphinx
-  ];
+  build-system = [ setuptools ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  dependencies = [ sphinx ];
 
-  checkInputs = [ defusedxml ];
+  nativeCheckInputs = [
+    defusedxml
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "breathe" ];
 
-  meta = with lib; {
+  meta = {
     description = "Sphinx Doxygen renderer";
     mainProgram = "breathe-apidoc";
-    homepage = "https://github.com/michaeljones/breathe";
-    license = licenses.bsd3;
-    maintainers = [ ];
-    inherit (sphinx.meta) platforms;
+    homepage = "https://github.com/breathe-doc/breathe";
+    license = lib.licenses.bsd3;
+    maintainers = lib.teams.sphinx.members;
   };
 }
