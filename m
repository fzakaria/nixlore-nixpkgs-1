From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.oryx: init at 0.2.7
Date: Mon, 30 Sep 2024 07:48:15 +0000
Message-ID: <345450.patch.1ccb718ccff2@nixpkgs.nixlore.dev>
In-Reply-To: <345450@nixpkgs.nixlore.dev>
References: <345450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345450/commits/1ccb718ccff2c4b01eda758bee990db82b43b38e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oryx/default.nix           | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/oryx/default.nix

diff --git a/pkgs/development/python-modules/oryx/default.nix b/pkgs/development/python-modules/oryx/default.nix
new file mode 100644
index 000000000000..fdf4780a801d
--- /dev/null
+++ b/pkgs/development/python-modules/oryx/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  jax,
+  jaxlib,
+  tensorflow-probability,
+
+  # tests
+  inference-gym,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "oryx";
+  version = "0.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jax-ml";
+    repo = "oryx";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-1n7ogGuFNAeOyXWe0/pAouhg2+aA3MXxlCcsrfqRTdU=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    jax
+    jaxlib
+    tensorflow-probability
+  ];
+
+  pythonImportsCheck = [ "oryx" ];
+
+  nativeCheckInputs = [
+    inference-gym
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Library for probabilistic programming and deep learning built on top of Jax";
+    homepage = "https://github.com/jax-ml/oryx";
+    changelog = "https://github.com/jax-ml/oryx/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00a7d3b83f51..c21f14c99612 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9452,6 +9452,8 @@ self: super: with self; {
 
   orvibo = callPackage ../development/python-modules/orvibo { };
 
+  oryx = callPackage ../development/python-modules/oryx { };
+
   os-client-config = callPackage ../development/python-modules/os-client-config { };
 
   os-service-types = callPackage ../development/python-modules/os-service-types { };
