From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-core: don't run cccl tests
Date: Sat, 12 Dec 2026 18:09:17 +0000
Message-ID: <601450.patch.d1d41a4dfd2f@nixpkgs.nixlore.dev>
In-Reply-To: <601450@nixpkgs.nixlore.dev>
References: <601450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601450/commits/d1d41a4dfd2f57096cfd63ffb8b2128dd09e7725
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-core/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index a567f4d2b557..897825200e84 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -151,6 +151,9 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     setuptools
   ];
 
+  # Don't collect the tests of the vendored CCCL submodule (third_party/cccl)
+  enabledTestPaths = [ "tests" ];
+
   disabledTests = [
     # Fail inside the sandbox:
     #   cuda.bindings.nvml.UnknownError: Unknown Error
