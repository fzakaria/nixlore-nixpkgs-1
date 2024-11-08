From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python313Packages.pure-eval: 0.2.2 -> 0.2.3
Date: Fri, 08 Nov 2024 22:48:24 +0000
Message-ID: <354627.patch.e76fbe62bef0@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/e76fbe62bef07f205ee03548adb079e3db0971ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/alexmojaki/pure_eval/compare/v0.2.2...v0.2.3
---
 .../development/python-modules/pure-eval/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pure-eval/default.nix b/pkgs/development/python-modules/pure-eval/default.nix
index a94abf72712a..e9c48fe6c51d 100644
--- a/pkgs/development/python-modules/pure-eval/default.nix
+++ b/pkgs/development/python-modules/pure-eval/default.nix
@@ -9,22 +9,22 @@
 }:
 
 buildPythonPackage rec {
-  pname = "pure_eval";
-  version = "0.2.2";
+  pname = "pure-eval";
+  version = "0.2.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "alexmojaki";
-    repo = pname;
+    repo = "pure_eval";
     rev = "v${version}";
-    hash = "sha256-9N+UcgAv30s4ctgsBrOHiix4BoXhKPgxH/GOz/NIFdU=";
+    hash = "sha256-gdP8/MkzTyjkZaWUG5PoaOtBqzbCXYNYBX2XBLWLh18=";
   };
 
-  buildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [ toml ];
+  dependencies = [ toml ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
