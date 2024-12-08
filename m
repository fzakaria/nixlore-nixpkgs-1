From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python312Packages.shelljob: init at 0.6.3
Date: Sun, 08 Dec 2024 01:58:33 +0000
Message-ID: <363017.patch.ad038e0229dd@nixpkgs.nixlore.dev>
In-Reply-To: <363017@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017/commits/ad038e0229ddb9c26cc17b1de9cc877c01b050cc
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shelljob/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/shelljob/default.nix

diff --git a/pkgs/development/python-modules/shelljob/default.nix b/pkgs/development/python-modules/shelljob/default.nix
new file mode 100644
index 000000000000..b5b268cf3e05
--- /dev/null
+++ b/pkgs/development/python-modules/shelljob/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "shelljob";
+  version = "0.6.3";
+
+  src = fetchFromGitHub {
+    owner = "mortoray";
+    repo = "shelljob";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-UJ8DcQaYUiZMZ4hh2juQ/HUwY4LtH6GDjZWioNnfBmw=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    cd test
+  '';
+
+  # These assume FHS
+  disabledTests = [
+    "test_basic"
+    "test_example"
+  ];
+
+  pythonImportsCheck = [ "shelljob" ];
+
+  meta = {
+    description = "Provides a clean way to execute subprocesses, either one or multiple in parallel, capture their output and monitor progress";
+    homepage = "https://github.com/mortoray/shelljob";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gamedungeon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf53dda7a053..3cce91274155 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15139,6 +15139,8 @@ self: super: with self; {
 
   shellingham = callPackage ../development/python-modules/shellingham { };
 
+  shelljob = callPackage ../development/python-modules/shelljob { };
+
   shiboken2 = toPythonModule (callPackage ../development/python-modules/shiboken2 {
     inherit (pkgs) cmake llvmPackages_15 qt5;
   });
