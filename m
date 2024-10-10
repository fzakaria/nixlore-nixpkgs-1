From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.plumbum: 1.8.3 -> 1.9.0
Date: Thu, 10 Oct 2024 20:25:54 +0000
Message-ID: <347796.patch.be06c18e8730@nixpkgs.nixlore.dev>
In-Reply-To: <347796@nixpkgs.nixlore.dev>
References: <347796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347796/commits/be06c18e8730bd5eaa28742364301720b27b1725
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tomerfiliba/plumbum/compare/refs/tags/v1.8.3...v1.9.0

Changelog: https://github.com/tomerfiliba/plumbum/releases/tag/v1.9.0
---
 .../python-modules/plumbum/default.nix        | 35 ++++++++++---------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
index 42a9234a08d0..4f2227563068 100644
--- a/pkgs/development/python-modules/plumbum/default.nix
+++ b/pkgs/development/python-modules/plumbum/default.nix
@@ -2,46 +2,47 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  hatchling,
   hatch-vcs,
-  openssh,
-  ps,
+  hatchling,
+  paramiko,
   psutil,
+  pytest-cov-stub,
   pytest-mock,
   pytest-timeout,
   pytestCheckHook,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "plumbum";
-  version = "1.8.3";
-  format = "pyproject";
+  version = "1.9.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "tomerfiliba";
     repo = "plumbum";
     rev = "refs/tags/v${version}";
-    hash = "sha256-k2H/FBQAWrCN1P587s/OhiCGNasMKEFJYIBIU808rlE=";
+    hash = "sha256-3PAvSjZ0+BMq+/g4qNNZl27KnAm01fWFYxBBY+feNTU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace '"--cov-config=setup.cfg", ' ""
-  '';
-
-  nativeBuildInputs = [
+  build-system = [
     hatchling
     hatch-vcs
   ];
 
+  optional-dependencies = {
+    ssh = [ paramiko ];
+  };
+
   nativeCheckInputs = [
-    openssh
-    ps
     psutil
+    pytest-cov-stub
     pytest-mock
     pytest-timeout
     pytestCheckHook
-  ];
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   preCheck = ''
     export HOME=$TMP
@@ -63,9 +64,9 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    description = "Module Shell Combinators";
     changelog = "https://github.com/tomerfiliba/plumbum/releases/tag/v${version}";
-    description = " Plumbum: Shell Combinators";
-    homepage = " https://github.com/tomerfiliba/plumbum ";
+    homepage = " https://github.com/tomerfiliba/plumbum";
     license = licenses.mit;
     maintainers = [ ];
   };
