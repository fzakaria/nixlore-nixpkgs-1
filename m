From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python312Packages.toggl-cli: migrate to pytest-cov-stub
Date: Tue, 30 Jul 2024 18:24:14 +0000
Message-ID: <331138.patch.01fc2fa28d93@nixpkgs.nixlore.dev>
In-Reply-To: <331138@nixpkgs.nixlore.dev>
References: <331138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331138/commits/01fc2fa28d93f55171e02820f605e02db1b1f4ce
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/toggl-cli/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/toggl-cli/default.nix b/pkgs/development/python-modules/toggl-cli/default.nix
index 8e221c312bae..81b90b520552 100644
--- a/pkgs/development/python-modules/toggl-cli/default.nix
+++ b/pkgs/development/python-modules/toggl-cli/default.nix
@@ -13,6 +13,7 @@
   prettytable,
   pytest-mock,
   pytestCheckHook,
+  pytest-cov-stub,
   pythonOlder,
   requests,
   setuptools,
@@ -37,7 +38,7 @@ buildPythonPackage rec {
     substituteInPlace requirements.txt \
       --replace-fail "==" ">="
     substituteInPlace pytest.ini \
-      --replace ' --cov toggl -m "not premium"' ""
+      --replace ' -m "not premium"' ""
   '';
 
   build-system = [
@@ -60,6 +61,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
     pytest-mock
     faker
     factory-boy
