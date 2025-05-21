From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.staticvectors: init at 0.2.0
Date: Wed, 21 May 2025 22:39:02 +0000
Message-ID: <409569.patch.f4603dcf7eed@nixpkgs.nixlore.dev>
In-Reply-To: <409569@nixpkgs.nixlore.dev>
References: <409569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409569/commits/f4603dcf7eed4b17dd2f9687d06d9d181ff0ccd9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/staticvectors/default.nix  | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/staticvectors/default.nix

diff --git a/pkgs/development/python-modules/staticvectors/default.nix b/pkgs/development/python-modules/staticvectors/default.nix
new file mode 100644
index 000000000000..793f80902a8c
--- /dev/null
+++ b/pkgs/development/python-modules/staticvectors/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  huggingface-hub,
+  numpy,
+  safetensors,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "staticvectors";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "neuml";
+    repo = "staticvectors";
+    tag = "v${version}";
+    hash = "sha256-p3m22qLxQYma0WtkTE/GzHXkxNHjatqLOdeHh4vtyVc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    huggingface-hub
+    numpy
+    safetensors
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "staticvectors" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "Work with static vector models";
+    homepage = "https://github.com/neuml/staticvectors";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b75310f7202b..79506c4f0975 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16728,6 +16728,8 @@ self: super: with self; {
 
   staticmap = callPackage ../development/python-modules/staticmap { };
 
+  staticvectors = callPackage ../development/python-modules/staticvectors { };
+
   statistics = callPackage ../development/python-modules/statistics { };
 
   statmake = callPackage ../development/python-modules/statmake { };
