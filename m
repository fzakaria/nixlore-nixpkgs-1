From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python311Packages.dom-toml: init at 0.6.1
Date: Mon, 08 Jul 2024 11:31:10 +0000
Message-ID: <325516.patch.f5528a01239d@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/f5528a01239d5730adde512f44560aedb10cff68
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dom-toml/default.nix       | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/dom-toml/default.nix

diff --git a/pkgs/development/python-modules/dom-toml/default.nix b/pkgs/development/python-modules/dom-toml/default.nix
new file mode 100644
index 000000000000..8c0a58b8b8b8
--- /dev/null
+++ b/pkgs/development/python-modules/dom-toml/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, flit-core
+, domdf-python-tools
+, toml
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "dom-toml";
+  version = "0.6.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "dom_toml";
+    rev = "v${version}";
+    hash = "sha256-1K/u/nmTG8e1PqwZnt4ttype/RqX13vk9ONvVWY+lnI=";
+  };
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [
+    domdf-python-tools
+    toml
+  ];
+
+  pythonImportsCheck = [ "dom_toml" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "Dom's tools for Tom's Obvious, Minimal Language";
+    homepage = "https://github.com/domdfcoding/dom_toml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb5be0bc1adf..290dd77b901f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3448,6 +3448,8 @@ self: super: with self; {
 
   dokuwiki = callPackage ../development/python-modules/dokuwiki { };
 
+  dom-toml = callPackage ../development/python-modules/dom-toml { };
+
   domdf-python-tools = callPackage ../development/python-modules/domdf-python-tools { };
 
   domeneshop = callPackage ../development/python-modules/domeneshop { };
