From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python314Packages.dynamic-network-architectures: init at 0.4.4
Date: Tue, 20 May 2025 19:10:42 +0000
Message-ID: <409156.patch.45fa0401f5c9@nixpkgs.nixlore.dev>
In-Reply-To: <409156@nixpkgs.nixlore.dev>
References: <409156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409156/commits/45fa0401f5c953200d79f9d42032d0210913f195
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dynamic-network-architectures/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/dynamic-network-architectures/default.nix

diff --git a/pkgs/development/python-modules/dynamic-network-architectures/default.nix b/pkgs/development/python-modules/dynamic-network-architectures/default.nix
new file mode 100644
index 000000000000..cd8ec7899b74
--- /dev/null
+++ b/pkgs/development/python-modules/dynamic-network-architectures/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  einops,
+  numpy,
+  timm,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "dynamic-network-architectures";
+  version = "0.4.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MIC-DKFZ";
+    repo = "dynamic-network-architectures";
+    tag = "v${version}";
+    hash = "sha256-p66nQ7nPWmWZntQrPNaBbWRyhGmzOiki1/DpxGc4PHo=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    einops
+    numpy
+    timm
+    torch
+  ];
+
+  pythonRelaxDeps = [ "timm" ];
+
+  doCheck = false; # no tests (as of v0.3.1)
+
+  pythonImportsCheck = [ "dynamic_network_architectures" ];
+
+  meta = {
+    description = "Neural network architectures in Pytorch for varying image dimensions and channels";
+    homepage = "https://github.com/MIC-DKFZ/dynamic-network-architectures";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a60d6fb460c1..b7efec94ecfa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5460,6 +5460,10 @@ self: super: with self; {
 
   dynalite-panel = callPackage ../development/python-modules/dynalite-panel { };
 
+  dynamic-network-architectures =
+    callPackage ../development/python-modules/dynamic-network-architectures
+      { };
+
   e2b = callPackage ../development/python-modules/e2b { };
 
   e2b-code-interpreter = callPackage ../development/python-modules/e2b-code-interpreter { };
