From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.mediafile: 0.12.0 -> 0.13.0
Date: Sun, 23 Mar 2025 13:34:07 +0000
Message-ID: <392379.patch.e58434f1d2c9@nixpkgs.nixlore.dev>
In-Reply-To: <392379@nixpkgs.nixlore.dev>
References: <392379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392379/commits/e58434f1d2c9bce68309440f1a5adfad80545b74
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: beetbox/mediafile@refs/tags/v0.12.0...v0.13.0

Changelog: https://github.com/beetbox/mediafile/releases/tag/v0.13.0
---
 .../python-modules/mediafile/default.nix      | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/mediafile/default.nix b/pkgs/development/python-modules/mediafile/default.nix
index a8c82e79235b..ddf3f147eaff 100644
--- a/pkgs/development/python-modules/mediafile/default.nix
+++ b/pkgs/development/python-modules/mediafile/default.nix
@@ -3,31 +3,31 @@
   buildPythonPackage,
   fetchFromGitHub,
   flit-core,
+  filetype,
   mutagen,
   pytestCheckHook,
   pythonOlder,
-  six,
 }:
 
 buildPythonPackage rec {
   pname = "mediafile";
-  version = "0.12.0";
-  format = "pyproject";
+  version = "0.13.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "beetbox";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-5HHfG1hCIbM/QSXgB61yHNNWJTsuyAh6CQJ7SZhZuvo=";
+    repo = "mediafile";
+    tag = "v${version}";
+    hash = "sha256-Knp91nVPFkE2qYSZoWcOsMBNY+OBfWCPPNn+T1L8v0o=";
   };
 
-  nativeBuildInputs = [ flit-core ];
+  build-system = [ flit-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    filetype
     mutagen
-    six
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -37,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python interface to the metadata tags for many audio file formats";
     homepage = "https://github.com/beetbox/mediafile";
+    changelog = "https://github.com/beetbox/mediafile/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ lovesegfault ];
   };
