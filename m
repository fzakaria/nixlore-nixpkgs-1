From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python311Packages.facexlib: init at 0.2.5
Date: Fri, 17 Nov 2023 03:54:16 +0000
Message-ID: <268015.patch.d8df4767177c@nixpkgs.nixlore.dev>
In-Reply-To: <268015@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015/commits/d8df4767177cb40a67d81d8ee3b61fec324090ae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/facexlib/default.nix       | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/facexlib/default.nix

diff --git a/pkgs/development/python-modules/facexlib/default.nix b/pkgs/development/python-modules/facexlib/default.nix
new file mode 100644
index 000000000000..587f31df97e5
--- /dev/null
+++ b/pkgs/development/python-modules/facexlib/default.nix
@@ -0,0 +1,61 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+# build-system
+, cython_3
+, setuptools
+
+# dependencies
+, filterpy
+, numba
+, numpy
+, opencv4
+, pillow
+, scipy
+, torch
+, torchvision
+, tqdm
+}:
+
+buildPythonPackage rec {
+  pname = "facexlib";
+  version = "0.2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "xinntao";
+    repo = "facexlib";
+    rev = "v${version}";
+    hash = "sha256-2mqjGtrOigOxyGFEFZBK2/SqEhIv5cbrQU/bYDVje7Q=";
+  };
+
+  nativeBuildInputs = [
+    cython_3
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    filterpy
+    numba
+    numpy
+    opencv4
+    pillow
+    scipy
+    torch
+    torchvision
+    tqdm
+  ];
+
+  pythonImportsCheck = [
+    "facexlib"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/xinntao/facexlib/releases/tag/v${version}";
+    description = "FaceXlib aims at providing ready-to-use face-related functions based on current STOA open-source methods";
+    homepage = "https://github.com/xinntao/facexlib";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b38969d08ea7..340e60effd13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3772,6 +3772,8 @@ self: super: with self; {
 
   facedancer = callPackage ../development/python-modules/facedancer { };
 
+  facexlib = callPackage ../development/python-modules/facexlib { };
+
   face-recognition = callPackage ../development/python-modules/face-recognition { };
 
   face-recognition-models = callPackage ../development/python-modules/face-recognition/models.nix { };
