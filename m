From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/61] python313Packages.pytouchline-extended: init at 0.4.5
Date: Sun, 02 Mar 2025 20:04:04 +0000
Message-ID: <386461.patch.5d94c4cbe6c0@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/5d94c4cbe6c070b4790623fd9fdbf14d1e311f13
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytouchline-extended/default.nix          | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytouchline-extended/default.nix

diff --git a/pkgs/development/python-modules/pytouchline-extended/default.nix b/pkgs/development/python-modules/pytouchline-extended/default.nix
new file mode 100644
index 000000000000..d1acd2d5735e
--- /dev/null
+++ b/pkgs/development/python-modules/pytouchline-extended/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  faust-cchardet,
+  fetchFromGitHub,
+  httplib2,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pytouchline-extended";
+  version = "0.4.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "brondum";
+    repo = "pytouchline";
+    tag = version;
+    hash = "sha256-fcqm5fRuxB4YQkP48UclGgo4KohXu2OU7w1Nr6i9c6s=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '$GITHUB_REF_NAME' '${version}'
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    faust-cchardet
+    httplib2
+  ];
+
+  pythonImportsCheck = [ "pytouchline_extended" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/brondum/pytouchline/releases/tag/${src.tag}";
+    description = "Roth Touchline interface library";
+    homepage = "https://github.com/brondum/pytouchline";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 309b8755eb91..4a80989958fc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11111,6 +11111,8 @@ self: super: with self; {
 
   pytorch3d = callPackage ../development/python-modules/pytorch3d { };
 
+  pytouchline-extended = callPackage ../development/python-modules/pytouchline-extended { };
+
   pytouchlinesl = callPackage ../development/python-modules/pytouchlinesl { };
 
   pyuca = callPackage ../development/python-modules/pyuca { };
