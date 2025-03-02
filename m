From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/61] python313Packages.aiowebdav2: init at 0.3.1
Date: Sun, 02 Mar 2025 20:03:30 +0000
Message-ID: <386461.patch.35fadddcd452@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/35fadddcd452bd2c1cd89def4e2cefc8657188fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiowebdav2/default.nix     | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiowebdav2/default.nix

diff --git a/pkgs/development/python-modules/aiowebdav2/default.nix b/pkgs/development/python-modules/aiowebdav2/default.nix
new file mode 100644
index 000000000000..52a7bcd5a153
--- /dev/null
+++ b/pkgs/development/python-modules/aiowebdav2/default.nix
@@ -0,0 +1,55 @@
+{
+  aiofiles,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  lxml,
+  poetry-core,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  python-dateutil,
+  yarl,
+}:
+
+buildPythonPackage rec {
+  pname = "aiowebdav2";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jpbede";
+    repo = "aiowebdav2";
+    tag = "v${version}";
+    hash = "sha256-421c/3UYq/xtv5Zm4j2dje1KH2HOvPrVlmfMA4NX4pA=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    aiofiles
+    aiohttp
+    lxml
+    python-dateutil
+    yarl
+  ];
+
+  pythonImportsCheck = [ "aiowebdav2" ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/jpbede/aiowebdav2/releases/tag/${src.tag}";
+    description = "Async Python 3 client for WebDAV";
+    homepage = "https://github.com/jpbede/aiowebdav2";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebf54b29e2d1..de77d768c5ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -487,6 +487,8 @@ self: super: with self; {
 
   aioweenect = callPackage ../development/python-modules/aioweenect { };
 
+  aiowebdav2 = callPackage ../development/python-modules/aiowebdav2 { };
+
   aiowebostv = callPackage ../development/python-modules/aiowebostv { };
 
   aiowmi = callPackage ../development/python-modules/aiowmi { };
