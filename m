From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.podgen: init at 1.1.0
Date: Wed, 08 Jan 2025 00:04:27 +0000
Message-ID: <371959.patch.1f95d5851082@nixpkgs.nixlore.dev>
In-Reply-To: <371959@nixpkgs.nixlore.dev>
References: <371959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371959/commits/1f95d585108265af303bdbd4192a1031ab14ee19
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/podgen/default.nix         | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/podgen/default.nix

diff --git a/pkgs/development/python-modules/podgen/default.nix b/pkgs/development/python-modules/podgen/default.nix
new file mode 100644
index 000000000000..0a7e23210d09
--- /dev/null
+++ b/pkgs/development/python-modules/podgen/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  dateutils,
+  future,
+  lxml,
+  python-dateutil,
+  pytz,
+  requests,
+  tinytag,
+  pytest-mock,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "podgen";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tobinus";
+    repo = "python-podgen";
+    tag = "v${version}";
+    hash = "sha256-IlTbKWNdEHJmEPdslKphZLB5IVERxNL/wqCMbJDHkD4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    dateutils
+    future
+    lxml
+    python-dateutil
+    pytz
+    requests
+    tinytag
+  ];
+
+  pythonImportsCheck = [ "podgen" ];
+
+  nativeCheckInputs = [
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    # test requires downloading content
+    "podgen/tests/test_media.py"
+  ];
+
+  meta = {
+    description = "Python module to generate Podcast feeds";
+    downloadPage = "https://github.com/tobinus/python-podgen";
+    changelog = "https://github.com/tobinus/python-podgen/blob/v${version}/CHANGELOG.md";
+    homepage = "https://podgen.readthedocs.io/en/latest/";
+    license = with lib.licenses; [
+      bsd2
+      lgpl3
+    ];
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a341d150247..2333c19ad188 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10920,6 +10920,8 @@ self: super: with self; {
 
   podcats = callPackage ../development/python-modules/podcats { };
 
+  podgen = callPackage ../development/python-modules/podgen { };
+
   podman = callPackage ../development/python-modules/podman { };
 
   poetry-core = callPackage ../development/python-modules/poetry-core { };
