From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qir-runner: init at 0.7.5
Date: Thu, 20 Feb 2025 09:43:29 +0000
Message-ID: <383607.patch.167ca8146c29@nixpkgs.nixlore.dev>
In-Reply-To: <383607@nixpkgs.nixlore.dev>
References: <383607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383607/commits/167ca8146c29885fa417d1c7556f9ea62313fd38
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qir-runner/package.nix | 43 ++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/qi/qir-runner/package.nix

diff --git a/pkgs/by-name/qi/qir-runner/package.nix b/pkgs/by-name/qi/qir-runner/package.nix
new file mode 100644
index 000000000000..2d1270274f63
--- /dev/null
+++ b/pkgs/by-name/qi/qir-runner/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  llvmPackages_19,
+  libffi,
+  zlib,
+  libxml2,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "qir-runner";
+  version = "0.7.5";
+
+  src = fetchFromGitHub {
+    owner = "qir-alliance";
+    repo = "qir-runner";
+    tag = "v${version}";
+    hash = "sha256-65ioZ+7Xo4ocpFFVvwtY6Hn1FKuI48hcAfbAjPnSYEs=";
+  };
+
+  nativeBuildInputs = [ llvmPackages_19.llvm ];
+  buildInputs = [
+    libffi
+    zlib
+    libxml2
+  ];
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-ciQ6TFl+LNBVrIwhCdpzbaQz72W7EC5wj85PW29UV0M=";
+
+  meta = {
+    description = "QIR bytecode runner to assist with QIR development and validation";
+    mainProgram = "qir-runner";
+    homepage = "https://qir-alliance.github.io/qir-runner";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.bbenno ];
+    # llvm-sys crate locates llvm by calling llvm-config
+    # which is not available when cross compiling
+    broken = stdenv.buildPlatform != stdenv.hostPlatform;
+  };
+}
