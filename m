From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conduit: init at 0.9.3
Date: Tue, 18 Mar 2025 14:07:39 +0000
Message-ID: <390967.patch.8701d7668458@nixpkgs.nixlore.dev>
In-Reply-To: <390967@nixpkgs.nixlore.dev>
References: <390967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390967/commits/8701d7668458a00d5372886436a76eeb70d9988b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conduit/package.nix | 65 +++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/co/conduit/package.nix

diff --git a/pkgs/by-name/co/conduit/package.nix b/pkgs/by-name/co/conduit/package.nix
new file mode 100644
index 000000000000..22c208d18637
--- /dev/null
+++ b/pkgs/by-name/co/conduit/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  openmpi,
+
+  # passthru
+  conduit,
+  nix-update-script,
+
+  mpiSupport ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "conduit";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "LLNL";
+    repo = "conduit";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-R7DiMwaMG9VfqDJiO3kFPb76j6P2GZl/6qLxDfVex8A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeDir = "../src";
+
+  buildInputs = lib.optionals mpiSupport [
+    openmpi
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_MPI" mpiSupport)
+  ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    make test
+
+    runHook postInstallCheck
+  '';
+  doInstallCheck = true;
+
+  passthru = {
+    tests = {
+      withMpi = conduit.override { mpiSupport = true; };
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Simplified Data Exchange for HPC Simulations";
+    homepage = "https://github.com/LLNL/conduit";
+    changelog = "https://github.com/LLNL/conduit/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.bsd3Lbnl;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = lib.platforms.all;
+  };
+})
