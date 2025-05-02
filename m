From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python313Packages.google-maps-routing: init at 0.6.15
Date: Fri, 02 May 2025 15:57:04 +0000
Message-ID: <403659.patch.987357b6406e@nixpkgs.nixlore.dev>
In-Reply-To: <403659@nixpkgs.nixlore.dev>
References: <403659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403659/commits/987357b6406ea6d270a488b5225c6fa37f0bb49c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-maps-routing/default.nix           | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-maps-routing/default.nix

diff --git a/pkgs/development/python-modules/google-maps-routing/default.nix b/pkgs/development/python-modules/google-maps-routing/default.nix
new file mode 100644
index 000000000000..44f9937339ce
--- /dev/null
+++ b/pkgs/development/python-modules/google-maps-routing/default.nix
@@ -0,0 +1,53 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  google-api-core,
+  google-auth,
+  google-geo-type,
+  lib,
+  proto-plus,
+  protobuf,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "google-maps-routing";
+  version = "0.6.15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "google-cloud-python";
+    tag = "google-maps-routing-v${version}";
+    hash = "sha256-5PzidE1CWN+pt7+gcAtbuXyL/pq6cnn0MCRkBfmeUSw=";
+  };
+
+  sourceRoot = "${src.name}/packages/google-maps-routing";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    google-api-core
+    google-auth
+    proto-plus
+    protobuf
+    google-geo-type
+  ] ++ google-api-core.optional-dependencies.grpc;
+
+  pythonImportsCheck = [ "google.maps.routing_v2" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/googleapis/google-cloud-python/blob/${src.tag}/packages/google-maps-routing/CHANGELOG.md";
+    description = "Google Maps Routing API client library";
+    homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-maps-routing";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fd7c4caf035..17399c03e007 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5863,6 +5863,8 @@ self: super: with self; {
 
   google-i18n-address = callPackage ../development/python-modules/google-i18n-address { };
 
+  google-maps-routing = callPackage ../development/python-modules/google-maps-routing { };
+
   google-nest-sdm = callPackage ../development/python-modules/google-nest-sdm { };
 
   google-pasta = callPackage ../development/python-modules/google-pasta { };
