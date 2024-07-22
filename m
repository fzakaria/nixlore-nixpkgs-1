From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] home-assistant.python.pkgs.pytest-homeassistant-custom-component: init at 0.13.147
Date: Mon, 22 Jul 2024 10:07:24 +0000
Message-ID: <329118.patch.9205db197e51@nixpkgs.nixlore.dev>
In-Reply-To: <329118@nixpkgs.nixlore.dev>
References: <329118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329118/commits/9205db197e513d81d0ab6a68fa0d9b4fd03187c6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix       |  2 +
 .../pytest-homeassistant-custom-component.nix | 58 +++++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 3d64bf38457d..0aca399b8931 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -455,6 +455,8 @@ let
       # internal python packages only consumed by home-assistant itself
       home-assistant-frontend = self.callPackage ./frontend.nix { };
       home-assistant-intents = self.callPackage ./intents.nix { };
+      homeassistant = self.toPythonModule home-assistant;
+      pytest-homeassistant-custom-component = self.callPackage ./pytest-homeassistant-custom-component.nix { };
     })
   ];
 
diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
new file mode 100644
index 000000000000..c3c9deec7f22
--- /dev/null
+++ b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  bcrypt,
+  freezegun,
+  homeassistant,
+  pytest-asyncio,
+  pytest-socket,
+  requests-mock,
+  syrupy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-homeassistant-custom-component";
+  version = "0.13.147";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "MatthewFlamm";
+    repo = "pytest-homeassistant-custom-component";
+    rev = "refs/tags/${version}";
+    hash = "sha256-FivgP0tKmu9QKPSVU9c/3SNduyKoSeAquHysdHSs11E=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = true;
+
+  dependencies = [
+    aiohttp
+    bcrypt
+    freezegun
+    homeassistant
+    pytest-asyncio
+    pytest-socket
+    requests-mock
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "pytest_homeassistant_custom_component.plugins" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    changelog = "https://github.com/MatthewFlamm/pytest-homeassistant-custom-component/blob/${src.rev}/CHANGELOG.md";
+    description = "Package to automatically extract testing plugins from Home Assistant for custom component testing";
+    homepage = "https://github.com/MatthewFlamm/pytest-homeassistant-custom-component";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
