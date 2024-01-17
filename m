From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.unique-log-filter: init at 0.1.0
Date: Wed, 17 Jan 2024 09:37:59 +0000
Message-ID: <281492.patch.57a19d87d096@nixpkgs.nixlore.dev>
In-Reply-To: <281492@nixpkgs.nixlore.dev>
References: <281492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281492/commits/57a19d87d0968a29ab050bb8e3caba089af269d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A log filter that removes duplicate log messages

https://github.com/twizmwazin/unique_log_filter
---
 .../unique-log-filter/default.nix             | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/unique-log-filter/default.nix

diff --git a/pkgs/development/python-modules/unique-log-filter/default.nix b/pkgs/development/python-modules/unique-log-filter/default.nix
new file mode 100644
index 000000000000..07b2a9a305e0
--- /dev/null
+++ b/pkgs/development/python-modules/unique-log-filter/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flit-core
+, pytestCheckHook
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "unique-log-filter";
+  version = "0.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "twizmwazin";
+    repo = "unique_log_filter";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-av1pVPDsO2dto5fhBK74jKfVsVY2ChyUE5NNja2B1Qw=";
+  };
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "unique_log_filter"
+  ];
+
+  meta = with lib; {
+    description = "A log filter that removes duplicate log messages";
+    homepage = "https://github.com/twizmwazin/unique_log_filter";
+    changelog = "https://github.com/twizmwazin/unique_log_filter/releases/tag/v${version}";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 32bbf7295f89..4d7559e6aee7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15642,6 +15642,8 @@ self: super: with self; {
 
   unifiled = callPackage ../development/python-modules/unifiled { };
 
+  unique-log-filter = callPackage ../development/python-modules/unique-log-filter { };
+
   units = callPackage ../development/python-modules/units { };
 
   unittest-data-provider = callPackage ../development/python-modules/unittest-data-provider { };
