From: "Alex Kireeff" <alexkireeff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] * added pytest-markdown-docs
Date: Wed, 31 Jan 2024 23:44:12 +0000
Message-ID: <285389.patch.0b26ce3a2995@nixpkgs.nixlore.dev>
In-Reply-To: <285389@nixpkgs.nixlore.dev>
References: <285389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285389/commits/0b26ce3a2995e8232063a2532e1e53875eaff84b
X-GitHub-Login: alexkireeff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-markdown-docs/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-markdown-docs/default.nix

diff --git a/pkgs/development/python-modules/pytest-markdown-docs/default.nix b/pkgs/development/python-modules/pytest-markdown-docs/default.nix
new file mode 100644
index 000000000000..8894aee99d40
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-markdown-docs/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, markdown-it-py
+, poetry-core
+, poetry-dynamic-versioning
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-markdown-docs";
+  version = "ccbf991a9a0b1cdb78eaf51e0b0d8e6f32faaf49";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "modal-labs";
+    repo = "pytest-markdown-docs";
+    # most recent release requires old version of markdown-it-py, so using commit
+    # rev = "/refs/tags/v${version}";
+    rev = version;
+    hash = "sha256-p86Oekdj4glW3U2samL7o8pz5Uma/LcDFvRvN5UhGzc=";
+  };
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    poetry-dynamic-versioning
+    markdown-it-py
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    homepage = "https://github.com/modal-labs/pytest-markdown-docs";
+    description = "Run markdown code fences through pytest.";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alexkireeff ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c3253da82ad7..2893fb885f44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11580,6 +11580,8 @@ self: super: with self; {
 
   pytest-logdog = callPackage ../development/python-modules/pytest-logdog { };
 
+  pytest-markdown-docs = callPackage ../development/python-modules/pytest-markdown-docs { };
+
   pytest-md-report = callPackage ../development/python-modules/pytest-md-report { };
 
   pytest-metadata = callPackage ../development/python-modules/pytest-metadata { };
