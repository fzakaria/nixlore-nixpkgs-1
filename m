From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.property-cached: init at 1.6.4
Date: Wed, 18 Jun 2025 15:03:11 +0000
Message-ID: <417884.patch.e9c52b5ce993@nixpkgs.nixlore.dev>
In-Reply-To: <417884@nixpkgs.nixlore.dev>
References: <417884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417884/commits/e9c52b5ce993cfa78a7c60343708c59088cd89ae
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
Co-authored-by: Aleksana <me@aleksana.moe>
---
 .../property-cached/default.nix               | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/property-cached/default.nix

diff --git a/pkgs/development/python-modules/property-cached/default.nix b/pkgs/development/python-modules/property-cached/default.nix
new file mode 100644
index 000000000000..5852d27c3fe2
--- /dev/null
+++ b/pkgs/development/python-modules/property-cached/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  freezegun,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "property-cached";
+  version = "1.6.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "althonos";
+    repo = "property-cached";
+    tag = "v${version}";
+    hash = "sha256-8kityZ++1TS22Ff7a5x5bQi0QBaHsNaP4E/Man8A28A=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    freezegun
+  ];
+
+  disabledTestPaths = [
+    # https://github.com/althonos/property-cached/pull/118
+    "tests/test_coroutine_cached_property.py"
+    "tests/test_async_cached_property.py"
+  ];
+  disabledTests = [
+    # https://github.com/pydanny/cached-property/issues/131
+    "test_threads_ttl_expiry"
+  ];
+
+  pythonImportsCheck = [ "property_cached" ];
+
+  meta = {
+    description = "Decorator for caching properties in classes";
+    homepage = "https://github.com/althonos/property-cached";
+    changelog = "https://github.com/althonos/property-cached/blob/v${version}/CHANGELOG.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e2bc6a2c695..58d65bf2b25c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11801,6 +11801,8 @@ self: super: with self; {
 
   propcache = callPackage ../development/python-modules/propcache { };
 
+  property-cached = callPackage ../development/python-modules/property-cached { };
+
   property-manager = callPackage ../development/python-modules/property-manager { };
 
   prophet = callPackage ../development/python-modules/prophet { };
