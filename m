From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-tippy: init at 0.4.3
Date: Wed, 14 May 2025 07:43:16 +0000
Message-ID: <406963.patch.12ed9e2343b0@nixpkgs.nixlore.dev>
In-Reply-To: <406963@nixpkgs.nixlore.dev>
References: <406963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406963/commits/12ed9e2343b097d747d736dee1fce9dd01a68ca2
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-tippy/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-tippy/default.nix

diff --git a/pkgs/development/python-modules/sphinx-tippy/default.nix b/pkgs/development/python-modules/sphinx-tippy/default.nix
new file mode 100644
index 000000000000..ec3a3adac2cd
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-tippy/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  beautifulsoup4,
+  jinja2,
+  requests,
+  sphinx,
+  sphinxHook,
+  furo,
+  myst-parser,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-tippy";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sphinx-extensions2";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-+EXvj8Q6eMu51Gh4hLD6h8I7PDZaeVH+2pZuQUMVH+4=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  nativeBuildInputs = [
+    sphinxHook
+    furo
+    myst-parser
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    jinja2
+    requests
+    sphinx
+  ];
+
+  pythonImportsCheck = [
+    "sphinx_tippy"
+  ];
+
+  meta = {
+    description = "Get rich tool tips in your sphinx documentation";
+    homepage = "https://sphinx-tippy.readthedocs.io/en/latest/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ minijackson ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a5613fb2c2f5..c9e7153ee3e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16858,6 +16858,8 @@ self: super: with self; {
 
   sphinx-thebe = callPackage ../development/python-modules/sphinx-thebe { };
 
+  sphinx-tippy = callPackage ../development/python-modules/sphinx-tippy { };
+
   sphinx-togglebutton = callPackage ../development/python-modules/sphinx-togglebutton { };
 
   sphinx-version-warning = callPackage ../development/python-modules/sphinx-version-warning { };
