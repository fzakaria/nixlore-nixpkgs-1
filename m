From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.libpysal: add changelog to meta
Date: Thu, 03 Apr 2025 05:44:55 +0000
Message-ID: <395667.patch.6f0b0855d58f@nixpkgs.nixlore.dev>
In-Reply-To: <395667@nixpkgs.nixlore.dev>
References: <395667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395667/commits/6f0b0855d58f198d229db83dbeafed90642c3153
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libpysal/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/libpysal/default.nix b/pkgs/development/python-modules/libpysal/default.nix
index c2de395698ac..007677277968 100644
--- a/pkgs/development/python-modules/libpysal/default.nix
+++ b/pkgs/development/python-modules/libpysal/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
   pname = "libpysal";
   version = "4.13.0";
   pyproject = true;
+
   disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
@@ -35,7 +36,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     beautifulsoup4
     fiona
     geopandas
@@ -81,6 +82,7 @@ buildPythonPackage rec {
   meta = {
     description = "Library of spatial analysis functions";
     homepage = "https://pysal.org/libpysal/";
+    changelog = "https://github.com/pysal/libpysal/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = lib.teams.geospatial.members;
   };
