From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyarrow: add patch for CVE-2023-47248
Date: Tue, 14 Nov 2023 00:45:30 +0000
Message-ID: <267333.patch.8fe4cd5a1f31@nixpkgs.nixlore.dev>
In-Reply-To: <267333@nixpkgs.nixlore.dev>
References: <267333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267333/commits/8fe4cd5a1f31b1c5e9b6f1ebe4cae94a9507fb02
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 90fae9e2722c..203a097e70ee 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -33,6 +33,16 @@ buildPythonPackage rec {
 
   sourceRoot = "apache-arrow-${version}/python";
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-47248.patch";
+      url = "https://github.com/apache/arrow/commit/f14170976372436ec1d03a724d8d3f3925484ecf.patch";
+      includes = [ "pyarrow/types.pxi" ];
+      stripLen = 1;
+      hash = "sha256-+4Fa+X7xylWiBCX9lh4PQ0zIIr3BAIV1VTzcXspBjWU=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     cython
