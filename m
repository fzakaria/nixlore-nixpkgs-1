From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.hass-opensprinkler: init at 1.5.1
Date: Thu, 10 Jul 2025 07:31:14 +0000
Message-ID: <423969.patch.f4352af1aa50@nixpkgs.nixlore.dev>
In-Reply-To: <423969@nixpkgs.nixlore.dev>
References: <423969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423969/commits/f4352af1aa50b34ded999221279d71a288fb752b
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyopensprinkler/default.nix               | 10 +++---
 .../hass-opensprinkler/package.nix            | 31 +++++++++++++++++++
 2 files changed, 35 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix

diff --git a/pkgs/development/python-modules/pyopensprinkler/default.nix b/pkgs/development/python-modules/pyopensprinkler/default.nix
index b95ae440bd14..52872cc92cff 100644
--- a/pkgs/development/python-modules/pyopensprinkler/default.nix
+++ b/pkgs/development/python-modules/pyopensprinkler/default.nix
@@ -5,8 +5,6 @@
   setuptools,
   aiohttp,
   backoff,
-  pytestCheckHook,
-  pytest-asyncio,
 }:
 
 buildPythonPackage rec {
@@ -28,10 +26,10 @@ buildPythonPackage rec {
     backoff
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
-  ];
+  # There are no unit tests upstream. The existing tests are unmaintained
+  # integration tests that run against a docker container.
+  # See <https://github.com/vinteo/py-opensprinkler/issues/4>.
+  doCheck = false;
 
   pythonImportsCheck = [ "pyopensprinkler" ];
 
diff --git a/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix b/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix
new file mode 100644
index 000000000000..de84fb136b7c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  pyopensprinkler,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "vinteo";
+  domain = "opensprinkler";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "vinteo";
+    repo = "hass-opensprinkler";
+    tag = "v${version}";
+    hash = "sha256-cq9BCN/lvEZ5xPt4cLOFwNP36S+u0hQr4o2gGFz0IGo=";
+  };
+
+  dependencies = [
+    pyopensprinkler
+  ];
+
+  meta = {
+    changelog = "https://github.com/vinteo/hass-opensprinkler/releases/tag/${src.tag}";
+    description = "OpenSprinkler Integration for Home Assistant";
+    homepage = "https://github.com/vinteo/hass-opensprinkler";
+    maintainers = with lib.maintainers; [ jfly ];
+    license = lib.licenses.mit;
+  };
+}
