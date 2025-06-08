From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.oic: init at 1.7.0
Date: Sun, 08 Jun 2025 03:16:27 +0000
Message-ID: <414903.patch.dd2ab14a80b5@nixpkgs.nixlore.dev>
In-Reply-To: <414903@nixpkgs.nixlore.dev>
References: <414903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414903/commits/dd2ab14a80b5f592e69c5fff4f0bd480c983e681
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit edf597637797d5af079dde91ae8c0a917d0dea97)
---
 .../python-modules/oic/default.nix            | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/oic/default.nix

diff --git a/pkgs/development/python-modules/oic/default.nix b/pkgs/development/python-modules/oic/default.nix
new file mode 100644
index 000000000000..3d222a196417
--- /dev/null
+++ b/pkgs/development/python-modules/oic/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  requests,
+  pycryptodomex,
+  pydantic-settings,
+  pyjwkest,
+  mako,
+  cryptography,
+  defusedxml,
+
+  # tests
+  pytestCheckHook,
+  freezegun,
+  responses,
+  testfixtures,
+}:
+
+buildPythonPackage rec {
+  pname = "oic";
+  version = "1.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CZ-NIC";
+    repo = "pyoidc";
+    tag = version;
+    hash = "sha256-7qEK1HWLEGCKu+gDAfbyT1a+sM9fVOfjtkqZ33GWv6U=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+    pycryptodomex
+    pydantic-settings
+    pyjwkest
+    mako
+    cryptography
+    defusedxml
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    freezegun
+    responses
+    testfixtures
+  ];
+
+  pythonImportsCheck = [ "oic" ];
+
+  meta = {
+    description = "OpenID Connect implementation in Python";
+    homepage = "https://github.com/CZ-NIC/pyoidc";
+    changelog = "https://github.com/CZ-NIC/pyoidc/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4b373b179da..b09bb30ad54c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10264,6 +10264,8 @@ self: super: with self; {
 
   ohme = callPackage ../development/python-modules/ohme { };
 
+  oic = callPackage ../development/python-modules/oic { };
+
   okonomiyaki = callPackage ../development/python-modules/okonomiyaki { };
 
   okta = callPackage ../development/python-modules/okta { };
