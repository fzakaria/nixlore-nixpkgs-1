From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jupyter-server-fileid: 0.9.2 -> 0.9.3
Date: Fri, 06 Sep 2024 18:15:08 +0000
Message-ID: <340155.patch.24766d69d60b@nixpkgs.nixlore.dev>
In-Reply-To: <340155@nixpkgs.nixlore.dev>
References: <340155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340155/commits/24766d69d60b1a7386244290e7900e366984212b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter-server/jupyter_server_fileid/compare/refs/tags/v0.9.2...v0.9.3

Changelog: https://github.com/jupyter-server/jupyter_server_fileid/blob/refs/tags/v0.9.3/CHANGELOG.md
---
 .../jupyter-server-fileid/default.nix            | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-server-fileid/default.nix b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
index 7f05c8c95863..01355ab24c23 100644
--- a/pkgs/development/python-modules/jupyter-server-fileid/default.nix
+++ b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
@@ -6,32 +6,36 @@
   hatchling,
   jupyter-events,
   jupyter-server,
+  click,
   pytest-jupyter,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "jupyter-server-fileid";
-  version = "0.9.2";
+  version = "0.9.3";
+  pyproject = true;
 
   disables = pythonOlder "3.7";
 
-  format = "pyproject";
-
   src = fetchFromGitHub {
     owner = "jupyter-server";
     repo = "jupyter_server_fileid";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ApCDBVjJqpkC5FGEjU/LxwWBunTkL6i5Ki85M6MMLE0=";
+    hash = "sha256-ob7hnqU7GdaDHEPF7+gwkmsboKZgiiLzzwxbBUwYHYo=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     jupyter-events
     jupyter-server
   ];
 
+  optional-dependencies = {
+    cli = [ click ];
+  };
+
   pythonImportsCheck = [ "jupyter_server_fileid" ];
 
   checkInputs = [
