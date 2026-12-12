From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meteo-lt-pkg: 0.7.3 -> 0.7.4
Date: Sat, 12 Dec 2026 03:32:31 +0000
Message-ID: <601152.patch.e90ffd8389bf@nixpkgs.nixlore.dev>
In-Reply-To: <601152@nixpkgs.nixlore.dev>
References: <601152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601152/commits/e90ffd8389bf6e9a567aaecab06f1681dbfe2af5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Brunas/meteo_lt-pkg/compare/v0.7.3...v0.7.4

Changelog: https://github.com/Brunas/meteo_lt-pkg/blob/v0.7.4/CHANGELOG.md
---
 .../python-modules/meteo-lt-pkg/default.nix        | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/meteo-lt-pkg/default.nix b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
index 29fb4d8a630b..ce9e80b043db 100644
--- a/pkgs/development/python-modules/meteo-lt-pkg/default.nix
+++ b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
@@ -10,22 +11,19 @@
 
 buildPythonPackage rec {
   pname = "meteo-lt-pkg";
-  version = "0.7.3";
+  version = "0.7.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Brunas";
     repo = "meteo_lt-pkg";
     tag = "v${version}";
-    hash = "sha256-BOLmU4Hj/vL8HUrRJ0mC2s/rPOXI5kqPQPsL7a8rip8=";
+    hash = "sha256-kBke5goUJ8e4YdOKUZVo338hW0p3ndSBtH1eIF7Y76k=";
   };
 
-  postPatch = ''
-    # tests do not freeze time properly
-    # https://github.com/Brunas/meteo_lt-pkg/issues/62
-    substituteInPlace tests/test_warnings_processor.py \
-      --replace-fail "2026" "2099"
-  '';
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
 
   build-system = [ setuptools ];
 
