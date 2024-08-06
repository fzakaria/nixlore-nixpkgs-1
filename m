From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.x-transformers: init at 1.32.2
Date: Tue, 06 Aug 2024 13:24:37 +0000
Message-ID: <332726.patch.3db022d0c267@nixpkgs.nixlore.dev>
In-Reply-To: <332726@nixpkgs.nixlore.dev>
References: <332726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332726/commits/3db022d0c2671728d334408f85f3fa088c2a3f1d
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/x-transformers/default.nix | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/x-transformers/default.nix

diff --git a/pkgs/development/python-modules/x-transformers/default.nix b/pkgs/development/python-modules/x-transformers/default.nix
new file mode 100644
index 000000000000..55a4830ec571
--- /dev/null
+++ b/pkgs/development/python-modules/x-transformers/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  einops,
+  torch,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "x-transformers";
+  version = "1.32.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "x_transformers";
+    inherit version;
+    hash = "sha256-NUIlJ+N2/6kz3rI0oc7bfYVWnMkZhvfljQ6zSwBPkWo=";
+  };
+
+  postPatch = ''
+    sed -i '/setup_requires=\[/,/\],/d' setup.py
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    einops
+    torch
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "x_transformers" ];
+
+  meta = {
+    description = "Concise but fully-featured transformer";
+    longDescription = ''
+      A simple but complete full-attention transformer with a set of promising experimental features from various papers
+    '';
+    homepage = "https://github.com/lucidrains/x-transformers";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca1af64ec373..1c942ffd1fa3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17479,6 +17479,8 @@ self: super: with self; {
 
   wyoming = callPackage ../development/python-modules/wyoming { };
 
+  x-transformers = callPackage ../development/python-modules/x-transformers { };
+
   x-wr-timezone = callPackage ../development/python-modules/x-wr-timezone { };
 
   x11-hash = callPackage ../development/python-modules/x11-hash { };
