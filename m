From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-repo-updater: 0.5.1 -> 0.5.2
Date: Thu, 03 Jul 2025 15:35:39 +0000
Message-ID: <422126.patch.5cb1f85e4aed@nixpkgs.nixlore.dev>
In-Reply-To: <422126@nixpkgs.nixlore.dev>
References: <422126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422126/commits/5cb1f85e4aed54de286e46f20ff57815da139fdf
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python was switched to 3.13 as the default and `gitup` started failing
with `ModuleNotFoundError: No module named 'pipes'`

It was fixed last year upstream but a new release was made just 3 weeks ago

https://www.github.com/earwig/git-repo-updater/issues/69
---
 .../version-management/git-repo-updater/default.nix       | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/git-repo-updater/default.nix b/pkgs/applications/version-management/git-repo-updater/default.nix
index d724bd6d8c38..21dda61f757d 100644
--- a/pkgs/applications/version-management/git-repo-updater/default.nix
+++ b/pkgs/applications/version-management/git-repo-updater/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonApplication,
+  hatchling,
   colorama,
   fetchPypi,
   gitpython,
@@ -8,14 +9,15 @@
 
 buildPythonApplication rec {
   pname = "gitup";
-  version = "0.5.1";
-  format = "setuptools";
+  version = "0.5.2";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1pa612rcc94nc461zs9sag9p46sycc214622b06gdn35rmwp0y2g";
+    sha256 = "sha256-51DWPJ9JOMrRdWGaiiL4qzo4VFFeT1rG5yyI6Ej+ZRw=";
   };
 
+  build-system = [ hatchling ];
   propagatedBuildInputs = [
     colorama
     gitpython
