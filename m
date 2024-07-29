From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.envs: Drop nose dependency
Date: Mon, 29 Jul 2024 03:35:27 +0000
Message-ID: <330762.patch.5fb2b84a1f42@nixpkgs.nixlore.dev>
In-Reply-To: <330762@nixpkgs.nixlore.dev>
References: <330762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330762/commits/5fb2b84a1f42bd21e601a11e62dff40e37ef18f4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/envs/default.nix           | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/envs/default.nix b/pkgs/development/python-modules/envs/default.nix
index c64f607795ba..7656c5b56ec8 100644
--- a/pkgs/development/python-modules/envs/default.nix
+++ b/pkgs/development/python-modules/envs/default.nix
@@ -4,8 +4,7 @@
   click,
   fetchPypi,
   jinja2,
-  mock,
-  nose,
+  pytestCheckHook,
   poetry-core,
   pythonOlder,
   terminaltables,
@@ -31,21 +30,11 @@ buildPythonPackage rec {
     terminaltables
   ];
 
-  # test rely on nose
-  doCheck = pythonOlder "3.12";
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  nativeCheckInputs = [
-    mock
-    nose
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    nosetests --with-isolation
+  pytestFlagsArray = [ "envs/tests.py" ];
 
-    runHook postCheck
-  '';
+  disabledTests = [ "test_list_envs" ];
 
   pythonImportsCheck = [ "envs" ];
 
