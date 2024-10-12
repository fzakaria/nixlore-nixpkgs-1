From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/58] python312Packages.hypothesis-auto: add optional-dependencies
Date: Sat, 12 Oct 2024 17:24:49 +0000
Message-ID: <348119.patch.f53ef0cd4d99@nixpkgs.nixlore.dev>
In-Reply-To: <348119@nixpkgs.nixlore.dev>
References: <348119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348119/commits/f53ef0cd4d99842e8b4f514a457ab79ce42e3910
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis-auto/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/hypothesis-auto/default.nix b/pkgs/development/python-modules/hypothesis-auto/default.nix
index 7dcaf5cd0578..13457576cdb4 100644
--- a/pkgs/development/python-modules/hypothesis-auto/default.nix
+++ b/pkgs/development/python-modules/hypothesis-auto/default.nix
@@ -5,6 +5,7 @@
   hypothesis,
   poetry-core,
   pydantic,
+  pytest,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -34,6 +35,10 @@ buildPythonPackage rec {
     pydantic
   ];
 
+  optional-dependencies = {
+    pytest = [ pytest ];
+  };
+
   pythonImportsCheck = [ "hypothesis_auto" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
