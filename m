From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyepsilla: init at 0.3.15
Date: Sun, 17 Mar 2024 11:21:51 +0000
Message-ID: <296615.patch.7db90b1cee3c@nixpkgs.nixlore.dev>
In-Reply-To: <296615@nixpkgs.nixlore.dev>
References: <296615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296615/commits/7db90b1cee3c3f8be6707c612d7483c53742f87b
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyepsilla/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyepsilla/default.nix

diff --git a/pkgs/development/python-modules/pyepsilla/default.nix b/pkgs/development/python-modules/pyepsilla/default.nix
new file mode 100644
index 000000000000..87e06f27dd60
--- /dev/null
+++ b/pkgs/development/python-modules/pyepsilla/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pythonOlder,
+  boto3,
+  posthog,
+  py-machineid,
+  pydantic,
+  requests,
+  sentry-sdk,
+}:
+buildPythonPackage rec {
+  pname = "pyepsilla";
+  version = "0.3.15";
+  pyproject = true;
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "epsilla-cloud";
+    repo = "epsilla-python-client";
+    rev = version;
+    hash = "sha256-ebeq6J6BeGHqYIlA02YK59S1vsYwXQZ2CgkCG3Wi16I=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    boto3
+    posthog
+    py-machineid
+    pydantic
+    requests
+    sentry-sdk
+  ];
+
+  pythonImportsCheck = [ "pyepsilla" ];
+
+  meta = with lib; {
+    description = "Python client for Epsilla Vector Database";
+    homepage = "https://github.com/epsilla-cloud/epsilla-python-client";
+    changelog = "https://github.com/epsilla-cloud/epsilla-python-client/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ loicreynier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41059f238981..584ac69eab7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13065,6 +13065,8 @@ self: super: with self; {
 
   pyepsg = callPackage ../development/python-modules/pyepsg { };
 
+  pyepsilla = callPackage ../development/python-modules/pyepsilla { };
+
   pyequihash = callPackage ../development/python-modules/pyequihash { };
 
   pyerfa = callPackage ../development/python-modules/pyerfa { };
