From: "offset---cyan" <offsetcyan@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepgram-sdk: init at 3.1.7
Date: Mon, 04 Mar 2024 16:11:37 +0000
Message-ID: <293287.patch.879edfb25158@nixpkgs.nixlore.dev>
In-Reply-To: <293287@nixpkgs.nixlore.dev>
References: <293287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293287/commits/879edfb2515876d56de650806802c5a0b5ba023b
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepgram-sdk/default.nix   | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/deepgram-sdk/default.nix

diff --git a/pkgs/development/python-modules/deepgram-sdk/default.nix b/pkgs/development/python-modules/deepgram-sdk/default.nix
new file mode 100644
index 000000000000..a1854f7efc3b
--- /dev/null
+++ b/pkgs/development/python-modules/deepgram-sdk/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, pythonOlder
+, setuptools
+, aiohttp
+, dataclasses-json
+, httpx
+, typing-extensions
+, verboselogs
+, websockets
+}:
+
+buildPythonPackage rec {
+  pname = "deepgram-sdk";
+  version = "3.1.7";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  doCheck = false;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-GZmVNvXBPv4o3ssssS8IEIRlPV1II1PpkISOhwj/Vo8=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    httpx
+    websockets
+    dataclasses-json
+    aiohttp
+    verboselogs
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "deepgram"
+  ];
+
+  meta = with lib; {
+    description = "Official Python SDK for Deepgram.";
+    homepage = "https://github.com/deepgram/deepgram-python-sdk";
+    changelog = "https://github.com/deepgram/deepgram-python-sdk/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ offsetcyan ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b340aa474648..51b4f723692a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2802,6 +2802,8 @@ self: super: with self; {
 
   deepdish = callPackage ../development/python-modules/deepdish { };
 
+  deepgram-sdk = callPackage ../development/python-modules/deepgram-sdk { };
+
   deepl = callPackage ../development/python-modules/deepl { };
 
   deepmerge = callPackage ../development/python-modules/deepmerge { };
