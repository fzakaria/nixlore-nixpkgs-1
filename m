From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pym3u8downloader: init at 0.1.5
Date: Sat, 17 Aug 2024 21:05:44 +0000
Message-ID: <335463.patch.835fa4c61020@nixpkgs.nixlore.dev>
In-Reply-To: <335463@nixpkgs.nixlore.dev>
References: <335463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335463/commits/835fa4c61020e6beff479e04011fcacac3b25022
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pym3u8downloader/default.nix              | 88 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/pym3u8downloader/default.nix

diff --git a/pkgs/development/python-modules/pym3u8downloader/default.nix b/pkgs/development/python-modules/pym3u8downloader/default.nix
new file mode 100644
index 000000000000..ff3ee2998537
--- /dev/null
+++ b/pkgs/development/python-modules/pym3u8downloader/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  pyloggermanager,
+  requests,
+  pym3u8downloader, # For package tests
+}:
+
+buildPythonPackage rec {
+  pname = "pym3u8downloader";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "coldsofttech";
+    repo = "pym3u8downloader";
+    rev = version;
+    hash = "sha256-Kcvtl4jP2pSiETTKUmuiBsysxaFfd4K/E2/nXY8Vlw8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyloggermanager
+    requests
+  ];
+
+  pythonImportsCheck = [ "pym3u8downloader" ];
+
+  doCheck = false;
+
+  passthru = {
+    tests = {
+      pytest = pym3u8downloader.overridePythonAttrs (previousPythonAttrs: {
+        TEST_SERVER_PORT = "8000";
+
+        postPatch =
+          previousPythonAttrs.postPatch or ""
+          + ''
+            # Patch test data location
+            substituteInPlace tests/commonclass.py \
+              --replace-fail \
+                "f'https://raw.githubusercontent.com/coldsofttech/pym3u8downloader/{branch_name}/tests/files'" \
+                "'http://localhost:$TEST_SERVER_PORT/tests/files'"
+            # Patch the `is_internet_connected()` method
+            substituteInPlace pym3u8downloader/__main__.py \
+              --replace-fail "'http://www.github.com'" "'http://localhost:$TEST_SERVER_PORT'"
+          '';
+
+        doCheck = true;
+
+        nativeCheckInputs = [ pytestCheckHook ];
+
+        preCheck =
+          previousPythonAttrs.preCheck or ""
+          + ''
+            python3 -m http.server "$TEST_SERVER_PORT" &
+            TEST_SERVER_PID="$!"
+          '';
+
+        postCheck =
+          previousPythonAttrs.postCheck or ""
+          + ''
+            kill -s TERM "$TEST_SERVER_PID"
+          '';
+      });
+    };
+  };
+
+  meta = {
+    description = "Python class to download and concatenate video files from M3U8 playlists";
+    longDescription = ''
+      M3U8 Downloader is a Python class designed to
+      download and concatenate video files from M3U8 playlists.
+      This class provides functionality to handle M3U8 playlist files,
+      download video segments,
+      concatenate them into a single video file,
+      and manage various error conditions.
+    '';
+    homepage = "https://github.com/coldsofttech/pym3u8downloader";
+    changelog = "https://github.com/coldsofttech/pym3u8downloader/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ShamrockLee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b8140fa845e..0f5b52364af8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10308,6 +10308,8 @@ self: super: with self; {
 
   pycketcasts = callPackage ../development/python-modules/pycketcasts { };
 
+  pycolorecho = callPackage ../development/python-modules/pycolorecho { };
+
   pycomm3 = callPackage ../development/python-modules/pycomm3 { };
 
   pycompliance = callPackage ../development/python-modules/pycompliance { };
@@ -11734,6 +11736,8 @@ self: super: with self; {
 
   py-libzfs = callPackage ../development/python-modules/py-libzfs { };
 
+  pyloggermanager = callPackage ../development/python-modules/pyloggermanager { };
+
   py-lru-cache = callPackage ../development/python-modules/py-lru-cache { };
 
   pylnk3 = callPackage ../development/python-modules/pylnk3 { };
@@ -11766,6 +11770,8 @@ self: super: with self; {
 
   pylzma = callPackage ../development/python-modules/pylzma { };
 
+  pym3u8downloader = callPackage ../development/python-modules/pym3u8downloader { };
+
   pymacaroons = callPackage ../development/python-modules/pymacaroons { };
 
   pymailgunner = callPackage ../development/python-modules/pymailgunner { };
