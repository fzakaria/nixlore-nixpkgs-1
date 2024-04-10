From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.schema-salad: adjust inputs
Date: Wed, 10 Apr 2024 14:39:38 +0000
Message-ID: <303126.patch.d76c4a6d8afc@nixpkgs.nixlore.dev>
In-Reply-To: <303126@nixpkgs.nixlore.dev>
References: <303126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303126/commits/d76c4a6d8afcfa06c4e2cc8496f839fff40a99d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/schema-salad/default.nix        | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index fc5511926432..8d267299add0 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -6,13 +6,18 @@
   fetchFromGitHub,
   importlib-resources,
   mistune,
+  mypy,
   mypy-extensions,
   pytestCheckHook,
+  pythonRelaxDepsHook,
   pythonOlder,
   rdflib,
   requests,
   ruamel-yaml,
   setuptools-scm,
+  types-dataclasses,
+  types-requests,
+  types-setuptools,
 }:
 
 buildPythonPackage rec {
@@ -29,16 +34,25 @@ buildPythonPackage rec {
     hash = "sha256-AgXqeiA4sP7KBnUpb2uMWq45G0LhJ5uLtORrOG4UuB0=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "black>=19.10b0,<23.12" "black>=19.10b0"
+  '';
+
   build-system = [ setuptools-scm ];
 
   dependencies =
     [
       cachecontrol
       mistune
+      mypy
       mypy-extensions
       rdflib
       requests
       ruamel-yaml
+      types-dataclasses
+      types-requests
+      types-setuptools
     ]
     ++ cachecontrol.optional-dependencies.filecache
     ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];
