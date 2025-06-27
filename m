From: "sh4k0" <carlofedep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.tensorpotential: implemented requested changes after revision
Date: Fri, 27 Jun 2025 12:30:12 +0000
Message-ID: <420514.patch.0c2916e560f6@nixpkgs.nixlore.dev>
In-Reply-To: <420514@nixpkgs.nixlore.dev>
References: <420514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420514/commits/0c2916e560f6758cd55b28dcb62f25940bee2094
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tensorpotential/default.nix               | 23 +++++++++++++++----
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tensorpotential/default.nix b/pkgs/development/python-modules/tensorpotential/default.nix
index f9d278fc0355..b69e83d15b11 100644
--- a/pkgs/development/python-modules/tensorpotential/default.nix
+++ b/pkgs/development/python-modules/tensorpotential/default.nix
@@ -9,20 +9,33 @@
 buildPythonPackage rec {
   pname = "tensorpotential";
   version = "0.5.1";
-  setuptools = true;
+  pyproject = true;
+
+  build-system = [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "ICAMS";
     repo = "grace-tensorpotential";
-    rev = "0.5.1";
+    tag = "0.5.1";
     hash = "sha256-nVIHW2aiV79Ul07lqt/juGc8oPYJUeb7TLtqMyOQjGs=";
   };
+  dependencies = with pkgs.python312Packages; [
+    tf-keras
+    scipy
+    numpy #<2.0.0
+    sumpy
+    #matscipy
+    pandas #<3.0.0
+    ase
+    pyyaml #>=6.0.2
+    tqdm
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "GRACE models and gracemaker (as implemented in TensorPotential package)";
     homepage = "https://github.com/ICAMS/grace-tensorpotential";
     changelog = "https://github.com/ICAMS/grace-tensorpotential/releases/tag/${version}";
-    license = with licenses; [ gpl2Only ];
-    maintainers = with maintainers; [ sh4k0 ];
+    license = with lib.licenses; [ gpl2Only ];
+    maintainers = with lib.maintainers; [ sh4k0 ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 56ce5f4d779d..9a3019396efc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17552,6 +17552,8 @@ self: super: with self; {
 
   tensorly = callPackage ../development/python-modules/tensorly { };
 
+  tensorpotential = callPackage ../development/python-modules/tensorpotential { };
+
   tensorrt = callPackage ../development/python-modules/tensorrt {
     cudaPackages = pkgs.cudaPackages_11;
   };
