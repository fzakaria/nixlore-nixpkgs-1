From: "dylan" <dylan@marimo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.loro: init at 1.5.4
Date: Thu, 08 May 2025 08:02:40 +0000
Message-ID: <405160.patch.81cdc8766c51@nixpkgs.nixlore.dev>
In-Reply-To: <405160@nixpkgs.nixlore.dev>
References: <405160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405160/commits/81cdc8766c5103825776294feec58f7db037234f
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/loro/default.nix           | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/loro/default.nix

diff --git a/pkgs/development/python-modules/loro/default.nix b/pkgs/development/python-modules/loro/default.nix
new file mode 100644
index 000000000000..ea6bb82e50cb
--- /dev/null
+++ b/pkgs/development/python-modules/loro/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "loro";
+  version = "1.5.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-vC1SLkwCkiytZe9d9t1OH+Vd360657XxdU81bM9C9jk=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-cjIHU2aMxkYMoulePmxFhuZrqMbnOkEL+Ar75+KCVFw=";
+  };
+
+  build-system = [
+    rustPlatform.maturinBuildHook
+    rustPlatform.cargoSetupHook
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Upstream test has hardcoded version and is rarely updated.
+    # See https://github.com/loro-dev/loro-py/issues/19
+    "test_version"
+  ];
+
+  meta = {
+    description = "Data collaborative and version-controlled JSON with CRDTs";
+    homepage = "https://github.com/loro-dev/loro-py";
+    changelog = "https://github.com/loro-dev/loro-py/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      dmadisetti
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e722cfc7ae0c..8b6489a2e6da 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8721,6 +8721,8 @@ self: super: with self; {
 
   loqedapi = callPackage ../development/python-modules/loqedapi { };
 
+  loro = callPackage ../development/python-modules/loro { };
+
   losant-rest = callPackage ../development/python-modules/losant-rest { };
 
   lottie = callPackage ../development/python-modules/lottie { };
