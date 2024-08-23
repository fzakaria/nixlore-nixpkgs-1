From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.towncrier: refactor
Date: Fri, 23 Aug 2024 20:34:15 +0000
Message-ID: <336858.patch.c6c45cd0378f@nixpkgs.nixlore.dev>
In-Reply-To: <336858@nixpkgs.nixlore.dev>
References: <336858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336858/commits/c6c45cd0378f39b3ad53a330a49083d315271976
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/towncrier/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/towncrier/default.nix b/pkgs/development/python-modules/towncrier/default.nix
index 52db06b8fcb5..580d82133f2d 100644
--- a/pkgs/development/python-modules/towncrier/default.nix
+++ b/pkgs/development/python-modules/towncrier/default.nix
@@ -27,14 +27,9 @@ buildPythonPackage rec {
     hash = "sha256-ATQj7n7tECsvOTwofSLZX2bxo+oQpLqoLSmAAafxivM=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "hatchling ~= 1.17.1" "hatchling"
-  '';
-
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs =
+  dependencies =
     [
       click
       incremental
@@ -58,10 +53,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Utility to produce useful, summarised news files";
-    mainProgram = "towncrier";
     homepage = "https://github.com/twisted/towncrier/";
     changelog = "https://github.com/twisted/towncrier/blob/${version}/NEWS.rst";
     license = licenses.mit;
     maintainers = [ ];
+    mainProgram = "towncrier";
   };
 }
