From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.deezer-python-async: init at 0.3.0
Date: Wed, 05 Mar 2025 20:30:10 +0000
Message-ID: <387392.patch.b5930cb68f5c@nixpkgs.nixlore.dev>
In-Reply-To: <387392@nixpkgs.nixlore.dev>
References: <387392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387392/commits/b5930cb68f5c37383a892307cf4c3b26c6dbbc34
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deezer-python-async/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/deezer-python-async/default.nix

diff --git a/pkgs/development/python-modules/deezer-python-async/default.nix b/pkgs/development/python-modules/deezer-python-async/default.nix
new file mode 100644
index 000000000000..b9be379b016e
--- /dev/null
+++ b/pkgs/development/python-modules/deezer-python-async/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  aiohttp,
+  asyncio-throttle,
+}:
+
+buildPythonPackage rec {
+  pname = "deezer-python-async";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "deezer-python-async";
+    tag = "v${version}";
+    hash = "sha256-uuAB+SC/ECG50ox/6Bi+94bAt+YZokeQChpDQUAK+zc=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    aiohttp
+    asyncio-throttle
+  ];
+
+  doCheck = false; # requires access to the deezer api
+
+  pythonImportsCheck = [
+    "deezer"
+  ];
+
+  meta = {
+    description = "Deezer client for python *but async";
+    homepage = "https://github.com/music-assistant/deezer-python-async";
+    changelog = "https://github.com/music-assistant/deezer-python-async/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5b2ff1f206f4..000ba7645a60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3194,6 +3194,8 @@ self: super: with self; {
 
   deezer-python = callPackage ../development/python-modules/deezer-python { };
 
+  deezer-python-async = callPackage ../development/python-modules/deezer-python-async { };
+
   defang = callPackage ../development/python-modules/defang { };
 
   defcon = callPackage ../development/python-modules/defcon { };
