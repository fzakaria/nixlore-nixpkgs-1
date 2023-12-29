From: "Ashton Fagg" <ashton@fagg.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtsam: init at 4.2
Date: Fri, 29 Dec 2023 22:46:37 +0000
Message-ID: <277630.patch.e29dbd9a5e4f@nixpkgs.nixlore.dev>
In-Reply-To: <277630@nixpkgs.nixlore.dev>
References: <277630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277630/commits/e29dbd9a5e4f9b82228f8730ab82ad704788439d
X-GitHub-Login: fagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtsam/package.nix | 74 +++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtsam/package.nix

diff --git a/pkgs/by-name/gt/gtsam/package.nix b/pkgs/by-name/gt/gtsam/package.nix
new file mode 100644
index 000000000000..2f001fca7b76
--- /dev/null
+++ b/pkgs/by-name/gt/gtsam/package.nix
@@ -0,0 +1,74 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, boost
+, eigen
+, metis
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtsam";
+  version = "4.2";
+
+  src = fetchFromGitHub {
+    owner = "borglab";
+    repo = "gtsam";
+    rev = "${version}";
+    hash = "sha256-HjpGrHclpm2XsicZty/rX/RM/762wzmj4AAoEfni8es=";
+  };
+
+  patches = [
+    # Fixes missing include directive in test suite. This causes an error for newer gcc.
+    (fetchpatch {
+      url = "https://github.com/borglab/gtsam/commit/05f741e08361b55a212adf197cb211275e58ab32.patch";
+      hash = "sha256-POjbCjlFAkbLCvnAAmHhcKbCIoOE1NP5TAUhGTpbL5Y=";
+     })
+  ];
+
+  buildInputs = [
+    boost
+    eigen
+    metis
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DGTSAM_BUILD_EXAMPLES_ALWAYS=OFF"
+    "-DGTSAM_BUILD_TIMING_ALWAYS=OFF"
+    "-DGTSAM_BUILD_PYTHON=OFF"           # TODO(fagg): Optional?
+    "-DGTSAM_INSTALL_MATLAB_TOOLBOX=OFF"
+    "-DGTSAM_USE_QUATERNIONS=OFF"
+    "-DGTSAM_USE_POSE3_EXPMAP=ON"
+    "-DGTSAM_USE_ROT3_EXPMAP=ON"
+    "-DGTSAM_USE_TBB=OFF"                # TODO(fagg): Optional?
+    "-DGTSAM_USE_SYSTEM_EIGEN=ON"
+    "-DGTSAM_USE_EIGEN_MKL_OPENMP=OFF"
+    "-DGTSAM_USE_EIGEN_MKL=OFF"
+    "-DEIGEN_USE_MKL_ALL=OFF"
+    "-DGTSAM_ALLOCATOR_BOOSTPOOL=OFF"    # TODO(fagg): This should work, but newer gcc complains.
+    "-DGTSAM_ALLOCATOR_TBB=OFF"
+    "-DGTSAM_ALLOCATOR_STL=ON"
+    "-DGTSAM_THROW_CHEIRALITY_EXCEPTION=ON"
+    "-DGTSAM_SUPPORT_NESTED_DISSECTION=ON"
+    "-DGTSAM_USE_TANGENT_PREINTEGRATION=ON"
+    "-DGTSAM_USE_SYSTEM_METIS=ON"
+    "-DGTSAM_SLOW_BUT_CORRECT_BETWEENFACTOR=OFF"
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Library for sensor fusion with factor graphs and Bayes networks";
+    homepage = "https://gtsam.org";
+    licenses = licenses.bsd3;
+    maintainers = with maintainers; [ fagg ];
+    platforms = platforms.linux;
+    changelog = "https://github.com/borglab/gtsam/releases/tag/${src.rev}";
+  };
+}
