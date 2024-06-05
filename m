From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.patchpy: init at 2.0.4
Date: Wed, 05 Jun 2024 07:50:51 +0000
Message-ID: <317377.patch.fa7de8c12bb8@nixpkgs.nixlore.dev>
In-Reply-To: <317377@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377/commits/fa7de8c12bb81763eec50c8f552980c9356ad3ee
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/patchpy/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/patchpy/default.nix

diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
new file mode 100644
index 000000000000..64d900ef72f5
--- /dev/null
+++ b/pkgs/development/python-modules/patchpy/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  more-itertools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "patchpy";
+  version = "2.0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+
+    hash = "sha256-q+k9vYz5crCsBjI5QH7Xz3QVpntzrIXeO456dyrzf4I=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ more-itertools ];
+
+  pythonImportsCheck = [ "patchpy" ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Modern Python library for patch file parsing";
+    homepage = "https://github.com/MatthewScholefield/patchpy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    mainProgram = "patchpy";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 208db01f62b0..93d92f582bdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10343,6 +10343,8 @@ self: super: with self; {
 
   patch-ng = callPackage ../development/python-modules/patch-ng { };
 
+  patchpy = callPackage ../development/python-modules/patchpy { };
+
   path = callPackage ../development/python-modules/path { };
 
   path-and-address = callPackage ../development/python-modules/path-and-address { };
