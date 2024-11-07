From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.trubar: init at 0.3.4
Date: Thu, 07 Nov 2024 17:43:07 +0000
Message-ID: <354279.patch.6b4a1f6492d4@nixpkgs.nixlore.dev>
In-Reply-To: <354279@nixpkgs.nixlore.dev>
References: <354279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354279/commits/6b4a1f6492d424abaeee9c94163594a3d29b536e
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../python-modules/trubar/default.nix         | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/trubar/default.nix

diff --git a/pkgs/development/python-modules/trubar/default.nix b/pkgs/development/python-modules/trubar/default.nix
new file mode 100644
index 000000000000..ee58fe185e00
--- /dev/null
+++ b/pkgs/development/python-modules/trubar/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  gitUpdater,
+  pytestCheckHook,
+  libcst,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "trubar";
+  version = "0.3.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "janezd";
+    repo = "trubar";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ChKmeACEMnFcMYSdkdVlFiE3td171ihUS2A+qsP5ASk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    libcst
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "trubar" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Utility for translation of strings and f-strings in Python files";
+    homepage = "https://github.com/janezd/trubar";
+    changelog = "https://github.com/janezd/trubar/releases/tag/${version}";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.lucasew ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d44321e85813..d4d5fc42c852 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16415,6 +16415,8 @@ self: super: with self; {
 
   trove-classifiers = callPackage ../development/python-modules/trove-classifiers { };
 
+  trubar = callPackage ../development/python-modules/trubar { };
+
   trueskill = callPackage ../development/python-modules/trueskill { };
 
   truncnorm = callPackage ../development/python-modules/truncnorm { };
