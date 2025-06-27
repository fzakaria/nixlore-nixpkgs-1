From: "Alan Munoz" <afer.mg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Fri, 27 Jun 2025 15:50:27 +0000
Message-ID: <420566.patch.17b2a0ed5a69@nixpkgs.nixlore.dev>
In-Reply-To: <420566@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566/commits/17b2a0ed5a69d52f37fbd3bea552ecf42954fee3
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynng/default.nix          | 83 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 85 insertions(+)
 create mode 100644 pkgs/development/python-modules/pynng/default.nix

diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
new file mode 100644
index 000000000000..e3eb55ec0967
--- /dev/null
+++ b/pkgs/development/python-modules/pynng/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  cmake,
+  ninja,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  cffi,
+  sniffio,
+  pytest,
+  trio,
+  pytest-trio,
+  pytest-asyncio,
+}:
+let
+  nng = fetchFromGitHub {
+    owner = "nanomsg";
+    repo = "nng";
+    tag = "v1.6.0";
+    sha256 = "sha256-Kq8QxPU6SiTk0Ev2IJoktSPjVOlAS4/e1PQvw2+e8UA=";
+  };
+
+  mbedtls = fetchFromGitHub {
+    owner = "ARMmbed";
+    repo = "mbedtls";
+    tag = "v3.5.1";
+    sha256 = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
+  };
+
+in
+buildPythonPackage {
+  pname = "pynng";
+  version = "0.8.1-unstable-2025-05-14";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "codypiersall";
+    repo = "pynng";
+    rev = "2179328f8a858bbb3e177f66ac132bde4a5aa859";
+    sha256 = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  preBuild = ''
+    cp -r ${mbedtls} mbedtls
+    chmod -R +w mbedtls
+    cp -r ${nng} nng
+    chmod -R +w nng
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    cffi
+    sniffio
+    pytest
+    trio
+    pytest-trio
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [
+    "pynng"
+  ];
+
+  meta = {
+    description = "Python bindings for Nanomsg Next Generation";
+    homepage = "https://github.com/codypiersall/pynng";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ afermg ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 660922c1f2f8..700748743636 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13191,6 +13191,8 @@ self: super: with self; {
 
   pynndescent = callPackage ../development/python-modules/pynndescent { };
 
+  pynng = callPackage ../development/python-modules/pynng { };
+
   pynobo = callPackage ../development/python-modules/pynobo { };
 
   pynordpool = callPackage ../development/python-modules/pynordpool { };
