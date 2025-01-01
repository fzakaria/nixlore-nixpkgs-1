From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tasmota-metrics: init at 0.4.3
Date: Wed, 01 Jan 2025 13:05:24 +0000
Message-ID: <369949.patch.587738b4cba5@nixpkgs.nixlore.dev>
In-Reply-To: <369949@nixpkgs.nixlore.dev>
References: <369949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369949/commits/587738b4cba59346bf9ad1a93b126cc208a3cd24
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tasmota-metrics/default.nix               | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/tasmota-metrics/default.nix

diff --git a/pkgs/development/python-modules/tasmota-metrics/default.nix b/pkgs/development/python-modules/tasmota-metrics/default.nix
new file mode 100644
index 000000000000..1b4a3efa461a
--- /dev/null
+++ b/pkgs/development/python-modules/tasmota-metrics/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "tasmota-metrics";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-pl9JIdsR/GaNmzXdRRDCEsILp9V4ZGIlRVj/ZcGCAi0=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+    python3.pkgs.pyyaml
+  ];
+
+  pythonImportsCheck = [ "tasmota_metrics" ];
+
+  meta = with lib; {
+    description = "Show metrics of espressif firmware map";
+    homepage = "https://github.com/Jason2866/tasmota-metrics";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ davhau ];
+    mainProgram = "tasmota-metrics";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1056a924484e..d0462d0bdfbd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15745,6 +15745,8 @@ self: super: with self; {
 
   taskw-ng = callPackage ../development/python-modules/taskw-ng { };
 
+  tasmota-metrics = callPackage ../development/python-modules/tasmota-metrics { };
+
   tatsu = callPackage ../development/python-modules/tatsu { };
 
   taxi = callPackage ../development/python-modules/taxi { };
