From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.qh3: init at 1.5.4
Date: Tue, 24 Jun 2025 15:36:26 +0000
Message-ID: <419602.patch.10534f21bba7@nixpkgs.nixlore.dev>
In-Reply-To: <419602@nixpkgs.nixlore.dev>
References: <419602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419602/commits/10534f21bba7a6919421c1d7b9709ff270eaf4f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qh3/default.nix            | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/qh3/default.nix

diff --git a/pkgs/development/python-modules/qh3/default.nix b/pkgs/development/python-modules/qh3/default.nix
new file mode 100644
index 000000000000..b53871ad97d5
--- /dev/null
+++ b/pkgs/development/python-modules/qh3/default.nix
@@ -0,0 +1,74 @@
+{
+  buildPythonPackage,
+  cmake,
+  cryptography,
+  fetchFromGitHub,
+  lib,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+  rustPlatform,
+  stdenv,
+}:
+
+buildPythonPackage rec {
+  pname = "qh3";
+  version = "1.5.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jawah";
+    repo = "qh3";
+    tag = "v${version}";
+    hash = "sha256-VlqkZk+7803dzwMBFpsSSQUSVu5/1jKouwuK7jNuMGU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-Dgx7CSH+XyVZSVHAcr65QULsY//rxgeQe5jYQQkSjHc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    rustPlatform.bindgenHook
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.cc.isGNU [
+      "-Wno-error=stringop-overflow"
+    ]
+  );
+
+  pythonImportsCheck = [ "qh3" ];
+
+  nativeCheckInputs = [
+    cryptography
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  preCheck = ''
+    # import from $out
+    rm -r qh3
+  '';
+
+  disabledTests = lib.optionals stdenv.buildPlatform.isDarwin [
+    # ConnectionError
+    "test_connect_and_serve_ipv4"
+  ];
+
+  meta = {
+    changelog = "https://github.com/jawah/qh3/blob/${src.tag}/CHANGELOG.rst";
+    description = "Lightweight QUIC and HTTP/3 implementation in Python";
+    homepage = "https://github.com/jawah/qh3";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26b8f22f5e0b..ceabd9c713f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15327,6 +15327,10 @@ self: super: with self; {
 
   qgrid = callPackage ../development/python-modules/qgrid { };
 
+  qh3 = callPackage ../development/python-modules/qh3 {
+    inherit (pkgs) cmake;
+  };
+
   qiling = callPackage ../development/python-modules/qiling { };
 
   qimage2ndarray = callPackage ../development/python-modules/qimage2ndarray { };
