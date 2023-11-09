From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm: init at 0.12
Date: Thu, 09 Nov 2023 08:12:44 +0000
Message-ID: <266417.patch.bce2b5799f70@nixpkgs.nixlore.dev>
In-Reply-To: <266417@nixpkgs.nixlore.dev>
References: <266417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266417/commits/bce2b5799f70edcb3565254b5672d7589abfa48e
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm/default.nix            | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm/default.nix

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
new file mode 100644
index 000000000000..56cdf6b42c30
--- /dev/null
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -0,0 +1,54 @@
+{ lib
+, buildPythonPackage
+, click
+, fetchFromGitHub
+, numpy
+, openai
+, pydantic
+, pytestCheckHook
+, python-ulid
+, pythonOlder
+, pyyaml
+, requests-mock
+, sqlite-migrate
+, sqlite-utils
+}:
+
+buildPythonPackage rec {
+  pname = "llm";
+  version = "0.12";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-aCqdw2co/cXrBwVY/k/aSLl3C22nlH5LvU2yir1/NnQ=";
+  };
+
+  propagatedBuildInputs = [
+    click
+    openai
+    pydantic
+    python-ulid
+    pyyaml
+    sqlite-migrate
+    sqlite-utils
+  ];
+
+  nativeCheckInputs = [
+    numpy
+    pytestCheckHook
+    requests-mock
+  ];
+
+  meta = with lib; {
+    description = "CLI utility and Python library for interacting with Large Language Models";
+    homepage = "https://llm.datasette.io/";
+    changelog = "https://github.com/simonw/llm/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ elohmeier ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c76f4ea814d6..a26ff6a13183 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6366,6 +6366,8 @@ self: super: with self; {
     inherit (pkgs) fuse;
   };
 
+  llm = callPackage ../development/python-modules/llm { };
+
   llvmlite = callPackage ../development/python-modules/llvmlite {
     # llvmlite always requires a specific version of llvm.
     llvm = pkgs.llvm_14;
