From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.hypothesis-auto: add optional-dependencies
Date: Sat, 12 Oct 2024 09:38:35 +0000
Message-ID: <348060.patch.76e8a95910cf@nixpkgs.nixlore.dev>
In-Reply-To: <348060@nixpkgs.nixlore.dev>
References: <348060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348060/commits/76e8a95910cfecfe4409125cb99485c787540eeb
X-GitHub-Login: fabaff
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
