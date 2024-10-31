From: "Jorik" <vanveenjorik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.textual-autocomplete: init at 3.0.0a12
Date: Thu, 31 Oct 2024 17:10:17 +0000
Message-ID: <352663.patch.52110e314a71@nixpkgs.nixlore.dev>
In-Reply-To: <352663@nixpkgs.nixlore.dev>
References: <352663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352663/commits/52110e314a71bccfdc5d4fa9cce6317f9db8f0b8
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../textual-autocomplete/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-autocomplete/default.nix

diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
new file mode 100644
index 000000000000..9b9a9848ef9e
--- /dev/null
+++ b/pkgs/development/python-modules/textual-autocomplete/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+  poetry-core,
+  textual,
+  typing-extensions,
+}:
+python3.pkgs.buildPythonPackage rec {
+  pname = "textual_autocomplete";
+  version = "3.0.0a12";
+  pyproject = true;
+
+  # Alpha versions of this packages are only available on Pypi for some reason
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-HSyeTSTH9XWryMYSy2q//0cG9qqrm5OVBrldroRUkwk=";
+  };
+
+  nativeBuildInputs = [ poetry-core ];
+
+  dependencies = [
+    textual
+    typing-extensions
+  ];
+
+  meta = {
+    description = "Python library that provides autocomplete capabilities to textual";
+    homepage = "https://pypi.org/project/textual-autocomplete";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jorikvanveen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e9a1128b354..2957586b0412 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15544,6 +15544,8 @@ self: super: with self; {
 
   textual = callPackage ../development/python-modules/textual { };
 
+  textual-autocomplete = callPackage ../development/python-modules/textual-autocomplete { };
+
   textual-dev = callPackage ../development/python-modules/textual-dev { };
 
   textual-fastdatatable = callPackage ../development/python-modules/textual-fastdatatable { };
