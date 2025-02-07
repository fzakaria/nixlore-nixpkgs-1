From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.diff-cover: refactor
Date: Fri, 07 Feb 2025 15:22:55 +0000
Message-ID: <380113.patch.b92e8eeefa29@nixpkgs.nixlore.dev>
In-Reply-To: <380113@nixpkgs.nixlore.dev>
References: <380113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380113/commits/b92e8eeefa29843f6b8e6416afab90a793a802a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diff-cover/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/diff-cover/default.nix b/pkgs/development/python-modules/diff-cover/default.nix
index 7079f082b028..c1e0f4f64b85 100644
--- a/pkgs/development/python-modules/diff-cover/default.nix
+++ b/pkgs/development/python-modules/diff-cover/default.nix
@@ -21,7 +21,7 @@
 buildPythonPackage rec {
   pname = "diff-cover";
   version = "9.2.1";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -31,9 +31,9 @@ buildPythonPackage rec {
     hash = "sha256-X6Wy1xzPXRbNIipxwsoGnZv1+j1lf2+sm02cIzeTI78=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     chardet
     jinja2
     jinja2-pluralize
