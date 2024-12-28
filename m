From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.python-homeassistant-analytics: refactor
Date: Sat, 28 Dec 2024 10:15:05 +0000
Message-ID: <368779.patch.55a3ead0a734@nixpkgs.nixlore.dev>
In-Reply-To: <368779@nixpkgs.nixlore.dev>
References: <368779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368779/commits/55a3ead0a734881e7de5007296d0410e5daebc90
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-homeassistant-analytics/default.nix       | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-homeassistant-analytics/default.nix b/pkgs/development/python-modules/python-homeassistant-analytics/default.nix
index d882c33c65c4..0a30076c9e9b 100644
--- a/pkgs/development/python-modules/python-homeassistant-analytics/default.nix
+++ b/pkgs/development/python-modules/python-homeassistant-analytics/default.nix
@@ -16,6 +16,7 @@
   # tests
   pytestCheckHook,
   aioresponses,
+  pytest-cov-stub,
   pytest-asyncio,
   syrupy,
 }:
@@ -34,11 +35,6 @@ buildPythonPackage rec {
     hash = "sha256-TfD1N4KoeIVoDp1YoOhBw8E7adow1nU1N6vj2j3W2No=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "--cov" ""
-  '';
-
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -51,6 +47,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     aioresponses
+    pytest-cov-stub
     pytest-asyncio
     syrupy
   ];
@@ -58,10 +55,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "python_homeassistant_analytics" ];
 
   meta = with lib; {
+    description = "Asynchronous Python client for Home Assistant Analytics";
     changelog = "https://github.com/joostlek/python-homeassistant-analytics/releases/tag/v${version}";
-    description = "Asynchronous Python client for Homeassistant Analytics";
-    homepage = "https://github.com/joostlek/python-homeassistant-analytics
-";
+    homepage = "https://github.com/joostlek/python-homeassistant-analytics";
     license = licenses.mit;
     maintainers = with maintainers; [ jamiemagee ];
   };
