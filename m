From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/61] python313Packages.sensorpush-ha init at 1.3.2
Date: Sun, 02 Mar 2025 20:04:07 +0000
Message-ID: <386461.patch.f67ec8b4b4c8@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/f67ec8b4b4c8e34b047edde154e7d00f55078f86
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sensorpush-ha/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/sensorpush-ha/default.nix

diff --git a/pkgs/development/python-modules/sensorpush-ha/default.nix b/pkgs/development/python-modules/sensorpush-ha/default.nix
new file mode 100644
index 000000000000..647104ee4aea
--- /dev/null
+++ b/pkgs/development/python-modules/sensorpush-ha/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pydantic,
+  sensorpush-api,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "sensorpush-ha";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sstallion";
+    repo = "sensorpush-ha";
+    tag = "v${version}";
+    hash = "sha256-Gs6WprGscr9fiu78S0OY6624LA87Of7OWkNNnaWIxJk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pydantic
+    sensorpush-api
+  ];
+
+  pythonImportsCheck = [ "sensorpush_ha" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/sstallion/sensorpush-ha/blob/${src.tag}/CHANGELOG.md";
+    description = "SensorPush Cloud Home Assistant Library";
+    homepage = "https://github.com/sstallion/sensorpush-ha";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d7a8c9d6889..e2245891d3c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14968,6 +14968,8 @@ self: super: with self; {
 
   sensorpush-ble = callPackage ../development/python-modules/sensorpush-ble { };
 
+  sensorpush-ha = callPackage ../development/python-modules/sensorpush-ha { };
+
   sensoterra = callPackage ../development/python-modules/sensoterra { };
 
   sentencepiece = callPackage ../development/python-modules/sentencepiece {
