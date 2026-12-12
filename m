From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bitstring: add 4.4.0
Date: Sat, 12 Dec 2026 15:16:45 +0000
Message-ID: <601396.patch.fff694eee079@nixpkgs.nixlore.dev>
In-Reply-To: <601396@nixpkgs.nixlore.dev>
References: <601396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601396/commits/fff694eee07918c3be70ec1007120003a53b51f4
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bitstring/4.nix            | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/bitstring/4.nix

diff --git a/pkgs/development/python-modules/bitstring/4.nix b/pkgs/development/python-modules/bitstring/4.nix
new file mode 100644
index 000000000000..394512e480d1
--- /dev/null
+++ b/pkgs/development/python-modules/bitstring/4.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  bitarray,
+  setuptools,
+  hypothesis,
+  pytest-benchmark,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bitstring";
+  version = "4.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "scott-griffiths";
+    repo = "bitstring";
+    tag = finalAttrs.version;
+    hash = "sha256-6AHmQ8l22qJEcXdSstpehRogSBmAEVlB/Yhr44hGvuc=";
+  };
+
+  # tibs is only used by the optional Rust core (BITSTRING_USE_RUST_CORE=1);
+  # the default core uses bitarray, and nixpkgs' tibs is too new for 4.x.
+  pythonRemoveDeps = [ "tibs" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [ bitarray ];
+
+  nativeCheckInputs = [
+    hypothesis
+    pytest-benchmark
+    pytestCheckHook
+  ];
+
+  pytestFlags = [
+    "--benchmark-disable"
+  ];
+
+  disabledTestPaths = [
+    # require gfloat, which is not packaged
+    "tests/test_fp8.py"
+    "tests/test_mxfp.py"
+  ];
+
+  pythonImportsCheck = [ "bitstring" ];
+
+  # Keep the bulk updater from bumping this to bitstring 5.
+  passthru.skipBulkUpdate = true;
+
+  meta = {
+    description = "Module for binary data manipulation";
+    homepage = "https://github.com/scott-griffiths/bitstring";
+    changelog = "https://github.com/scott-griffiths/bitstring/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      prusnak
+      seberm
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbdcd2a07b33..41a820231c1f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2525,6 +2525,8 @@ self: super: with self; {
 
   bitstring = callPackage ../development/python-modules/bitstring { };
 
+  bitstring_4 = callPackage ../development/python-modules/bitstring/4.nix { };
+
   bitstruct = callPackage ../development/python-modules/bitstruct { };
 
   bittensor = callPackage ../development/python-modules/bittensor { };
