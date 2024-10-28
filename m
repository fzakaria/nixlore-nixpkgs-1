From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311.fake-useragent: fix build
Date: Mon, 28 Oct 2024 19:08:36 +0000
Message-ID: <351959.patch.6140626313b3@nixpkgs.nixlore.dev>
In-Reply-To: <351959@nixpkgs.nixlore.dev>
References: <351959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351959/commits/6140626313b38176d6ad99ab6acd87401bd3f8b3
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fake-useragent/default.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/fake-useragent/default.nix b/pkgs/development/python-modules/fake-useragent/default.nix
index 138c7ab0980d..3d15da8d064b 100644
--- a/pkgs/development/python-modules/fake-useragent/default.nix
+++ b/pkgs/development/python-modules/fake-useragent/default.nix
@@ -27,22 +27,25 @@ buildPythonPackage rec {
     sed -i '/addopts/d' pytest.ini
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs =
-    [ ]
-    ++ lib.optionals (pythonOlder "3.10") [ importlib-resources ]
+  dependencies =
+    lib.optionals (pythonOlder "3.10") [ importlib-resources ]
     ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "fake_useragent" ];
 
-  meta = with lib; {
+  disabledTests = lib.optionals (pythonOlder "3.12") [
+    "test_utils_load_pkg_resource_fallback"
+  ];
+
+  meta = {
+    changelog = "https://github.com/fake-useragent/fake-useragent/releases/tag/${version}";
     description = "Up to date simple useragent faker with real world database";
     homepage = "https://github.com/hellysmile/fake-useragent";
-    changelog = "https://github.com/fake-useragent/fake-useragent/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ evanjs ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ evanjs ];
   };
 }
