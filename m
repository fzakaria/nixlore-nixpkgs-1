From: "Rowan Skewes" <rowan.skewes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.logging-tree: init at 1.10
Date: Mon, 19 May 2025 02:48:05 +0000
Message-ID: <408583.patch.06b8eafa8ebc@nixpkgs.nixlore.dev>
In-Reply-To: <408583@nixpkgs.nixlore.dev>
References: <408583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408583/commits/06b8eafa8ebc4137b6f794ba6ab786af2882a299
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logging-tree/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/logging-tree/default.nix

diff --git a/pkgs/development/python-modules/logging-tree/default.nix b/pkgs/development/python-modules/logging-tree/default.nix
new file mode 100644
index 000000000000..884b0056f371
--- /dev/null
+++ b/pkgs/development/python-modules/logging-tree/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "logging-tree";
+  version = "1.10";
+
+  src = fetchFromGitHub {
+    owner = "brandon-rhodes";
+    repo = "logging_tree";
+    tag = version;
+    hash = "sha256-9MeCx708EUe5dmFkol+HISzdBX+yar1HjKIAwmg1msA=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+
+  pythonImportsCheck = [ "logging_tree" ];
+
+  meta = {
+    description = "Debug Python logging problems by printing out the tree of handlers you have defined";
+    homepage = "https://github.com/brandon-rhodes/logging_tree";
+    license = [ lib.licenses.bsd2 ];
+    maintainers = [ lib.maintainers.rskew ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b091dda03be..1318b805fd1d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8492,6 +8492,8 @@ self: super: with self; {
 
   logging-journald = callPackage ../development/python-modules/logging-journald { };
 
+  logging-tree = callPackage ../development/python-modules/logging-tree { };
+
   logical-unification = callPackage ../development/python-modules/logical-unification { };
 
   logilab-common = callPackage ../development/python-modules/logilab/common.nix {
