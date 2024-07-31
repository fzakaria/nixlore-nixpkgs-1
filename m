From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] python3Packages.torchcrepe: init at 0.0.23
Date: Wed, 31 Jul 2024 00:43:48 +0000
Message-ID: <331179.patch.f4511406d26d@nixpkgs.nixlore.dev>
In-Reply-To: <331179@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179/commits/f4511406d26da53e0ec5a71cd571144c7906b89c
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchcrepe/default.nix     | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchcrepe/default.nix

diff --git a/pkgs/development/python-modules/torchcrepe/default.nix b/pkgs/development/python-modules/torchcrepe/default.nix
new file mode 100644
index 000000000000..42b9f56f2ecd
--- /dev/null
+++ b/pkgs/development/python-modules/torchcrepe/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  librosa,
+  pytestCheckHook,
+  pythonOlder,
+  resampy,
+  scipy,
+  setuptools,
+  torch,
+  torchaudio,
+  tqdm,
+}:
+
+buildPythonPackage {
+  pname = "torchcrepe";
+  version = "0.0.23";
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "maxrmorrison";
+    repo = "torchcrepe";
+    # No releases: https://github.com/maxrmorrison/torchcrepe/commit/e2c305878ec7a89aec85a01f8d223a75a36d30b6
+    rev = "e2c305878ec7a89aec85a01f8d223a75a36d30b6";
+    hash = "sha256-fhBU5KFDNDG4g4KNivE/dRpMPyu1QNa9xKN6HIz3tK4=";
+  };
+
+  propagatedBuildInputs = [
+    librosa
+    resampy
+    scipy
+    torch
+    torchaudio
+    tqdm
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "torchcrepe" ];
+
+  meta = {
+    description = "Pytorch implementation of the CREPE pitch tracker";
+    homepage = "https://github.com/maxrmorrison/torchcrepe";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e4c373f8616..9dd8d1cd3d59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15656,6 +15656,8 @@ self: super: with self; {
     cudaPackages = pkgs.cudaPackages_12;
   };
 
+  torchcrepe = callPackage ../development/python-modules/torchcrepe { };
+
   torchdiffeq = callPackage ../development/python-modules/torchdiffeq { };
 
   torchmetrics = callPackage ../development/python-modules/torchmetrics { };
