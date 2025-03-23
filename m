From: "Issam E. Maghni" <issam.e.maghni@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.unity-test-parser: init at 0.1.1
Date: Sun, 23 Mar 2025 19:09:21 +0000
Message-ID: <392487.patch.6d9dabcebb11@nixpkgs.nixlore.dev>
In-Reply-To: <392487@nixpkgs.nixlore.dev>
References: <392487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392487/commits/6d9dabcebb115e093bd27e4235a859f7c48a4716
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../unity-test-parser/default.nix             | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/unity-test-parser/default.nix

diff --git a/pkgs/development/python-modules/unity-test-parser/default.nix b/pkgs/development/python-modules/unity-test-parser/default.nix
new file mode 100644
index 000000000000..4d5f3d5c5c2c
--- /dev/null
+++ b/pkgs/development/python-modules/unity-test-parser/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  setuptools,
+  junit-xml,
+  approvaltests,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "unity-test-parser";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ETCLabs";
+    repo = "unity-test-parser";
+    tag = "v${version}";
+    hash = "sha256-x5kbNvQn1RxGaHGnXWKAkaBfwCpGW7lHlkHaYRGqCyE=";
+  };
+
+  patches = [
+    # https://github.com/ETCLabs/unity-test-parser/pull/4
+    (fetchpatch {
+      url = "https://github.com/ETCLabs/unity-test-parser/commit/7f0a7bcacdffd1b89c7c87bc1be3e37482344d21.patch";
+      hash = "sha256-IWGSXFj+ZtAz9X6KTMuZ670m/2WifQfSCi5jqxegP6s=";
+    })
+
+    # https://github.com/ETCLabs/unity-test-parser/pull/5
+    (fetchpatch {
+      url = "https://github.com/ETCLabs/unity-test-parser/commit/6ac6de19ccd7e42d0da1a7b05031528fd1491e57.patch";
+      hash = "sha256-3xAuKRJyJgzVdzIIosFW5DnAczdGcxM3il5uLsvzyfs=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ junit-xml ];
+
+  nativeCheckInputs = [
+    approvaltests
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "unity_test_parser" ];
+
+  meta = {
+    description = "Unity test parser written in Python";
+    homepage = "https://github.com/ETCLabs/unity-test-parser";
+    changelog = "https://github.com/ETCLabs/unity-test-parser/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ concatime ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f2e076406130..381f596e916b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18124,6 +18124,8 @@ self: super: with self; {
 
   unittest-xml-reporting = callPackage ../development/python-modules/unittest-xml-reporting { };
 
+  unity-test-parser = callPackage ../development/python-modules/unity-test-parser { };
+
   univers = callPackage ../development/python-modules/univers { };
 
   universal-pathlib = callPackage ../development/python-modules/universal-pathlib { };
