From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.SMART: init at unstable-2025-03-05
Date: Wed, 05 Mar 2025 23:00:23 +0000
Message-ID: <387433.patch.966f7df96cb4@nixpkgs.nixlore.dev>
In-Reply-To: <387433@nixpkgs.nixlore.dev>
References: <387433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387433/commits/966f7df96cb4f57330ecfb9992ccc1124a2ddea9
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/SMART/default.nix          | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/SMART/default.nix

diff --git a/pkgs/development/python-modules/SMART/default.nix b/pkgs/development/python-modules/SMART/default.nix
new file mode 100644
index 000000000000..b0614e0fb1ce
--- /dev/null
+++ b/pkgs/development/python-modules/SMART/default.nix
@@ -0,0 +1,58 @@
+{
+  buildPythonPackage,
+  easydict,
+  fetchFromGitHub,
+  fetchpatch,
+  lib,
+  numpy,
+  pandas,
+  pytorch-lightning,
+  scipy,
+  setuptools,
+  torch-cluster,
+  torch-geometric,
+  torch-scatter,
+  torch,
+  tqdm,
+}:
+
+buildPythonPackage {
+  pname = "SMART";
+  version = "unstable-2025-03-05";
+  src = fetchFromGitHub {
+    owner = "rainmaker22";
+    repo = "SMART";
+    rev = "aaf1213ebabd50bb9e280c82cbd78912650d5d0f";
+    hash = "sha256-M6AfP9uPNgU6BZT96niA6kgmz9CO6doCLF5rUxfdLdM=";
+  };
+  pyproject = true;
+
+  patches = [
+    (fetchpatch {
+      name = "fix-pyproject-toml.patch";
+      url = "https://github.com/rainmaker22/SMART/commit/e84dadcc88193c8a3a7faf493af0ccc2a6755229.patch";
+      hash = "sha256-4XEPxA1usBfUX4Sf2pAnszqw/hybNGhI2wd5eYJYqFA=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    easydict
+    numpy
+    pandas
+    pytorch-lightning
+    scipy
+    torch
+    torch-cluster
+    torch-geometric
+    torch-scatter
+    tqdm
+  ];
+
+  meta = with lib; {
+    description = "SMART: Scalable Multi-agent Real-time Motion Generation via Next-token Prediction";
+    homepage = "https://github.com/rainmaker22/SMART";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebf54b29e2d1..6b97d01a071f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16123,6 +16123,8 @@ self: super: with self; {
 
   syrupy = callPackage ../development/python-modules/syrupy { };
 
+  SMART = callPackage ../development/python-modules/SMART { };
+
   tabcmd = callPackage ../development/python-modules/tabcmd { };
 
   tableaudocumentapi = callPackage ../development/python-modules/tableaudocumentapi { };
