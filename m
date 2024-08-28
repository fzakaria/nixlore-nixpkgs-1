From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aioazuredevops: 2.2.0 -> 2.2.1
Date: Wed, 28 Aug 2024 17:08:36 +0000
Message-ID: <337976.patch.ffd5b8bcce86@nixpkgs.nixlore.dev>
In-Reply-To: <337976@nixpkgs.nixlore.dev>
References: <337976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337976/commits/ffd5b8bcce86deccde4f061d47ce9a2fe92b9121
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timmo001/aioazuredevops/compare/refs/tags/2.2.0...2.2.1

Changelog: https://github.com/timmo001/aioazuredevops/releases/tag/2.2.1
---
 pkgs/development/python-modules/aioazuredevops/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioazuredevops/default.nix b/pkgs/development/python-modules/aioazuredevops/default.nix
index 9ecfe8e17ec2..1e74f4db22a7 100644
--- a/pkgs/development/python-modules/aioazuredevops/default.nix
+++ b/pkgs/development/python-modules/aioazuredevops/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "aioazuredevops";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -31,12 +31,14 @@ buildPythonPackage rec {
     owner = "timmo001";
     repo = "aioazuredevops";
     rev = "refs/tags/${version}";
-    hash = "sha256-1v58I9WOyyrp9n+qdvVeMZ3EObqP/06XCOZYS0nEvPU=";
+    hash = "sha256-RZBiFPzYtEoc51T3irVHL9xVlZgACyM2lu1TkMoatqU=";
   };
 
   postPatch = ''
     substituteInPlace requirements_setup.txt \
       --replace-fail "==" ">="
+    substituteInPlace aioazuredevops/_version.py \
+      --replace-fail ", dev=0" ""
   '';
 
   build-system = [
