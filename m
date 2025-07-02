From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytest-unmagic: init at 1.0.0
Date: Wed, 02 Jul 2025 17:53:07 +0000
Message-ID: <421865.patch.fe26703f5469@nixpkgs.nixlore.dev>
In-Reply-To: <421865@nixpkgs.nixlore.dev>
References: <421865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421865/commits/fe26703f5469257096f58a9f077ea145c9f8eb8b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-unmagic/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-unmagic/default.nix

diff --git a/pkgs/development/python-modules/pytest-unmagic/default.nix b/pkgs/development/python-modules/pytest-unmagic/default.nix
new file mode 100644
index 000000000000..946478de5f68
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-unmagic/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  flit-core,
+  pytest,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-unmagic";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dimagi";
+    repo = "pytest-unmagic";
+    tag = "v${version}";
+    hash = "sha256-5WnLjQ0RuwLBIZAbOJoQ0KBEnb7yUWTUFBKy+WgNctQ=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [ pytest ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "unmagic" ];
+
+  meta = {
+    description = "Pytest fixtures with conventional import semantics";
+    homepage = "https://github.com/dimagi/pytest-unmagic";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ jopejoe1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7291fcd58710..cf94cccf35a8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14231,6 +14231,8 @@ self: super: with self; {
 
   pytest-twisted = callPackage ../development/python-modules/pytest-twisted { };
 
+  pytest-unmagic = callPackage ../development/python-modules/pytest-unmagic { };
+
   pytest-unordered = callPackage ../development/python-modules/pytest-unordered { };
 
   pytest-variables = callPackage ../development/python-modules/pytest-variables { };
