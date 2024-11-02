From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.radish-bdd: fix missing yaml dependency
Date: Sat, 02 Nov 2024 16:39:56 +0000
Message-ID: <353167.patch.116732a91580@nixpkgs.nixlore.dev>
In-Reply-To: <353167@nixpkgs.nixlore.dev>
References: <353167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353167/commits/116732a9158048a8751537940793825aafc81c4a
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/m7wyckhw6ll6q2azfpivb0jqk9q9fm8z-python3.12-radish-bdd-0.17.1/bin/.radish-test-wrapped", line 6, in <module>
    from radish.testing.__main__ import main
  File "/nix/store/m7wyckhw6ll6q2azfpivb0jqk9q9fm8z-python3.12-radish-bdd-0.17.1/lib/python3.12/site-packages/radish/testing/__main__.py", line 15, in <module>
    from radish.testing.matches import test_step_matches_configs
  File "/nix/store/m7wyckhw6ll6q2azfpivb0jqk9q9fm8z-python3.12-radish-bdd-0.17.1/lib/python3.12/site-packages/radish/testing/matches.py", line 12, in <module>
    import yaml
ModuleNotFoundError: No module named 'yaml'
```

radish-test requires pyyaml at runtime.
---
 pkgs/development/python-modules/radish-bdd/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/radish-bdd/default.nix b/pkgs/development/python-modules/radish-bdd/default.nix
index 6e350cbccf71..37661847952b 100644
--- a/pkgs/development/python-modules/radish-bdd/default.nix
+++ b/pkgs/development/python-modules/radish-bdd/default.nix
@@ -41,6 +41,7 @@ buildPythonPackage rec {
     lxml
     parse-type
     pysingleton
+    pyyaml
     tag-expressions
   ];
 
@@ -48,7 +49,6 @@ buildPythonPackage rec {
     freezegun
     pytest-mock
     pytestCheckHook
-    pyyaml
   ];
 
   pythonImportsCheck = [ "radish" ];
@@ -60,6 +60,9 @@ buildPythonPackage rec {
     homepage = "https://radish-bdd.github.io/";
     changelog = "https://github.com/radish-bdd/radish/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ kalbasit ];
+    maintainers = with maintainers; [
+      kalbasit
+      l33tname
+    ];
   };
 }
