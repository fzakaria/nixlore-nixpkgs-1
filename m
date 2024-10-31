From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.monai: add minimal set of optional-dependencies needed for monai-label
Date: Thu, 31 Oct 2024 04:51:47 +0000
Message-ID: <352534.patch.80a18dc37f1a@nixpkgs.nixlore.dev>
In-Reply-To: <352534@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534/commits/80a18dc37f1af9cf08681efc398832e07f7f4e98
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/monai/default.nix          | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
index 1119f0b7993c..7132733e1332 100644
--- a/pkgs/development/python-modules/monai/default.nix
+++ b/pkgs/development/python-modules/monai/default.nix
@@ -10,6 +10,23 @@
   pybind11,
   torch,
   which,
+
+  # optional dependencies (incomplete; for monai-label):
+  fire,
+  gdown,
+  ignite,
+  itk,
+  lmdb,
+  nibabel,
+  numpymaxflow,
+  mlflow,
+  openslide,
+  pillow,
+  psutil,
+  scikit-image,
+  tensorboard,
+  torchvision,
+  tqdm,
 }:
 
 buildPythonPackage rec {
@@ -45,6 +62,24 @@ buildPythonPackage rec {
     torch
   ];
 
+  optional-dependencies = {
+    fire = [ fire ];
+    gdown = [ gdown ];
+    ignite = [ ignite ];
+    itk = [ itk ];
+    lmdb = [ lmdb ];
+    mlflow = [ mlflow ];
+    nibabel = [ nibabel ];
+    numpymaxflow = [ numpymaxflow ];
+    openslide = [ openslide ];
+    pillow = [ pillow ];
+    psutil = [ psutil ];
+    scikit-image = [ scikit-image ];
+    tensorboard = [ tensorboard ];
+    torchvision = [ torchvision ];
+    tqdm = [ tqdm ];
+  };
+
   env.BUILD_MONAI = 1;
 
   doCheck = false; # takes too long; tries to download data
