From: "Johannes Jeising" <johannes.jeising@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sphinx-immaterial: init at 0.12.2
Date: Sat, 03 Aug 2024 18:31:53 +0000
Message-ID: <332047.patch.25b13527ffdb@nixpkgs.nixlore.dev>
In-Reply-To: <332047@nixpkgs.nixlore.dev>
References: <332047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332047/commits/25b13527ffdb958e6eac6ba89ce3fa2a0647ef16
X-GitHub-Login: jsqu4re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-immaterial/default.nix             | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinx-immaterial/default.nix

diff --git a/pkgs/development/python-modules/sphinx-immaterial/default.nix b/pkgs/development/python-modules/sphinx-immaterial/default.nix
new file mode 100644
index 000000000000..977e2f25f70a
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-immaterial/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  npmHooks,
+  setuptools-scm,
+  poetry-core,
+  nodejs_18,
+  sphinx,
+  pydantic,
+  pydantic-extra-types,
+  appdirs,
+}:
+
+buildPythonPackage rec {
+  pname = "sphinx-immaterial";
+  version = "0.12.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jbms";
+    repo = "sphinx-immaterial";
+    rev = "v${version}";
+    hash = "sha256-d+2xddIXithxMnypfQDqylJXKGMf4mgmN/eD8BPMpt8=";
+  };
+
+  build-system = [
+    poetry-core
+    setuptools-scm
+  ];
+
+  nativeBuildInputs = [
+    nodejs_18
+    npmHooks.npmConfigHook
+  ];
+
+  dependencies = [
+    sphinx
+    pydantic
+    pydantic-extra-types
+    appdirs
+  ];
+
+  env.npmDeps = fetchNpmDeps {
+    name = "sphinx-immaterial-npm-deps";
+    src = "${src}";
+    hash = "sha256-NUKCAsn3Y9/gDkez5NgnCMKoQm45JSvR/oAepChDAJg=";
+  };
+
+  meta = {
+    lib.description = "Adaptation of the popular mkdocs-material theme for the Sphinx documentation tool";
+    lib.longDescription = ''
+      This theme is regularly maintained to stay up to date with the upstream mkdocs-material repository.
+      The HTML templates, JavaScript, and styles from the mkdocs-material theme are incorporated directly
+      with mostly minor modifications.
+
+      Independent of the upstream mkdocs-material theme, this theme integrates with and significantly
+      extends Sphinx’s API documentation functionality.
+
+      This theme is a fork of the sphinx-material theme, which proved the concept of a Sphinx theme based
+      on an earlier version of the mkdocs-material theme, but has now significantly diverged from the
+      upstream mkdocs-material repository.
+    '';
+    lib.homepage = "https://jbms.github.io/sphinx-immaterial/";
+    lib.license = lib.licenses.mit;
+    lib.maintainers = with lib.maintainers; [ jsqu4re ];
+  };
+}
