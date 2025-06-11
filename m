From: "Daniel J. Rollins" <me@deej.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.geojson-pydantic: init at 2.1.1
Date: Wed, 11 Jun 2025 16:14:58 +0000
Message-ID: <415886.patch.e6371132ba61@nixpkgs.nixlore.dev>
In-Reply-To: <415886@nixpkgs.nixlore.dev>
References: <415886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415886/commits/e6371132ba616642f775d5ccbf1f126851ac1bee
X-GitHub-Login: deej-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../geojson-pydantic/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/geojson-pydantic/default.nix

diff --git a/pkgs/development/python-modules/geojson-pydantic/default.nix b/pkgs/development/python-modules/geojson-pydantic/default.nix
new file mode 100644
index 000000000000..84d2c4b80565
--- /dev/null
+++ b/pkgs/development/python-modules/geojson-pydantic/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  pydantic,
+  shapely,
+}:
+
+buildPythonPackage rec {
+  pname = "geojson-pydantic";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "developmentseed";
+    repo = "geojson-pydantic";
+    tag = version;
+    hash = "sha256-XIhlZhHcBSIPGd+fFCA3CDnEoqoYvbEVmb+VFG22m5Q=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ pydantic ];
+
+  pythonImportsCheck = [ "geojson_pydantic" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [ shapely ];
+
+  meta = {
+    changelog = "https://github.com/developmentseed/geojson-pydantic/blob/${src.tag}/CHANGELOG.md";
+    description = "Suite of Pydantic models matching the GeoJSON specification RFC 7946";
+    homepage = "https://github.com/developmentseed/geojson-pydantic";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ deej-io ];
+    teams = [ lib.teams.geospatial ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee036578c4a5..78b7282bf52f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6785,6 +6785,8 @@ self: super: with self; {
 
   geojson-client = callPackage ../development/python-modules/geojson-client { };
 
+  geojson-pydantic = callPackage ../development/python-modules/geojson-pydantic { };
+
   geomet = callPackage ../development/python-modules/geomet { };
 
   geometric = callPackage ../development/python-modules/geometric { };
