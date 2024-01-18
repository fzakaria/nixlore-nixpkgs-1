From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.circt: init at 1.61.0
Date: Thu, 18 Jan 2024 05:36:35 +0000
Message-ID: <281689.patch.1eae569096a1@nixpkgs.nixlore.dev>
In-Reply-To: <281689@nixpkgs.nixlore.dev>
References: <281689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281689/commits/1eae569096a1fee18bbdb99dc797346f9b2cd7dc
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/circt/default.nix          | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 ++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/circt/default.nix

diff --git a/pkgs/development/python-modules/circt/default.nix b/pkgs/development/python-modules/circt/default.nix
new file mode 100644
index 000000000000..eb1c36a0faf2
--- /dev/null
+++ b/pkgs/development/python-modules/circt/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildPythonPackage
+
+, cmake
+, ninja
+, circt
+
+, python-modules-cmake
+, setuptools-scm
+, numpy
+, pyyaml
+, pybind11
+}:
+
+buildPythonPackage rec {
+  pname = "circt";
+  inherit (circt) version src;
+
+  format = "pyproject";
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  propagatedBuildInputs = [
+    python-modules-cmake
+    setuptools-scm
+    numpy
+    pyyaml
+    pybind11
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  preConfigure = ''
+    cd lib/Bindings/Python
+  '';
+
+  postPatch = ''
+    substituteInPlace lib/Bindings/Python/pyproject.toml --replace "setuptools_scm==7.1.0" "setuptools_scm"
+    substituteInPlace cmake/modules/GenVersionFile.cmake --replace "unknown git version" "${version}"
+  '';
+
+  pythonImportsCheck = [ "circt" ];
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  meta = with lib; {
+    description = "CIRCT python bindings";
+    homepage = "https://github.com/llvm/circt";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ sharzy pineapplehunter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ddfadf07d4a..282da4fc8457 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2045,6 +2045,11 @@ self: super: with self; {
 
   cinemagoer = callPackage ../development/python-modules/cinemagoer { };
 
+  circt = callPackage ../development/python-modules/circt {
+    inherit (pkgs) circt cmake;
+    python-modules-cmake = self.cmake;
+  };
+
   circuit-webhook = callPackage ../development/python-modules/circuit-webhook { };
 
   circuitbreaker = callPackage ../development/python-modules/circuitbreaker { };
