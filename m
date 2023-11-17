From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python311Packages.webdataset: init at 0.2.77
Date: Fri, 17 Nov 2023 03:54:18 +0000
Message-ID: <268015.patch.fa836be0b702@nixpkgs.nixlore.dev>
In-Reply-To: <268015@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015/commits/fa836be0b7022b4287836ff5f7aae46682154995
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/webdataset/default.nix     | 89 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/python-modules/webdataset/default.nix

diff --git a/pkgs/development/python-modules/webdataset/default.nix b/pkgs/development/python-modules/webdataset/default.nix
new file mode 100644
index 000000000000..e38158199756
--- /dev/null
+++ b/pkgs/development/python-modules/webdataset/default.nix
@@ -0,0 +1,89 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, stdenv
+
+# build-system
+, setuptools
+
+# dependencies
+, braceexpand
+, numpy
+, pyyaml
+
+# tests
+, imageio
+, lmdb
+, msgpack
+, pillow
+, pytestCheckHook
+, torch
+, torchvision
+}:
+
+buildPythonPackage rec {
+  pname = "webdataset";
+  version = "0.2.77";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "webdataset";
+    repo = "webdataset";
+    rev = version;
+    hash = "sha256-RhID5K80xSrd96PJsMRwKTQSQxdKhss9HobRrLC1Q5o=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    braceexpand
+    numpy
+    pyyaml
+  ];
+
+  pythonImportsCheck = [
+    "webdataset"
+  ];
+
+  nativeCheckInputs = [
+    imageio
+    lmdb
+    msgpack
+    pillow
+    pytestCheckHook
+    torch
+    torchvision
+  ];
+
+  disabledTests = [
+    # require network access
+    "test_batched"
+    "test_dataloader"
+    "test_decode_handlers"
+    "test_decoder"
+    "test_decoder"
+    "test_download"
+    "test_handlers"
+    "test_pipe"
+    "test_shard_syntax"
+    "test_torchvision"
+    "test_unbatched"
+    "test_yaml3"
+  ] ++ lib.optionals (stdenv.isAarch64) [
+    # dataloader crashes
+    "test_webloader"
+    "test_webloader2"
+    "test_webloader_repeat"
+    "test_webloader_unbatched"
+  ];
+
+  meta = with lib; {
+    changelog = "https://github.com/webdataset/webdataset/releases/tag/${version}";
+    description = "A high-performance Python-based I/O system for large (and small) deep learning problems, with strong support for PyTorch";
+    homepage = "https://github.com/webdataset/webdataset";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f5e1fe736e2..0d776fe90191 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15657,6 +15657,8 @@ self: super: with self; {
 
   webcolors = callPackage ../development/python-modules/webcolors { };
 
+  webdataset = callPackage ../development/python-modules/webdataset { };
+
   webdav4 = callPackage ../development/python-modules/webdav4 { };
 
   webdavclient3 = callPackage ../development/python-modules/webdavclient3 { };
