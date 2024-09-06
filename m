From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.hass-client: init at 1.2.0
Date: Fri, 06 Sep 2024 23:42:39 +0000
Message-ID: <340221.patch.79b2e91635ef@nixpkgs.nixlore.dev>
In-Reply-To: <340221@nixpkgs.nixlore.dev>
References: <340221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340221/commits/79b2e91635ef29197884ecd398e4e756c4e2d297
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hass-client/default.nix    | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/hass-client/default.nix

diff --git a/pkgs/development/python-modules/hass-client/default.nix b/pkgs/development/python-modules/hass-client/default.nix
new file mode 100644
index 000000000000..29b1a94965c2
--- /dev/null
+++ b/pkgs/development/python-modules/hass-client/default.nix
@@ -0,0 +1,56 @@
+{
+  aiodns,
+  aiohttp,
+  brotli,
+  buildPythonPackage,
+  faust-cchardet,
+  fetchFromGitHub,
+  lib,
+  orjson,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "hass-client";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "python-hass-client";
+    rev = "refs/tags/${version}";
+    hash = "sha256-FA3acaXLWcBMDsabLPxVk6EArSxcTAnmFeO1ixTXB1Q=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  optional-dependencies = {
+    speedups = [
+      aiodns
+      brotli
+      faust-cchardet
+      orjson
+    ];
+  };
+
+  pythonImportsCheck = [
+    "hass_client"
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/music-assistant/python-hass-client/releases/tag/${version}";
+    description = "Basic client for connecting to Home Assistant over websockets and REST";
+    homepage = "https://github.com/music-assistant/python-hass-client";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 792c1de8f33a..a1567654feaf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5523,6 +5523,8 @@ self: super: with self; {
 
   hap-python = callPackage ../development/python-modules/hap-python { };
 
+  hass-client = callPackage ../development/python-modules/hass-client { };
+
   hass-nabucasa = callPackage ../development/python-modules/hass-nabucasa { };
 
   hass-splunk = callPackage ../development/python-modules/hass-splunk { };
