From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.govee-lan: tests are broken
Date: Mon, 22 Jul 2024 10:16:18 +0000
Message-ID: <329121.patch.2ece9131207b@nixpkgs.nixlore.dev>
In-Reply-To: <329121@nixpkgs.nixlore.dev>
References: <329121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329121/commits/2ece9131207b82a3e5b3dfec4be6e0b28b347126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/govee-lan/default.nix   | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/govee-lan/default.nix b/pkgs/servers/home-assistant/custom-components/govee-lan/default.nix
index 60c58bb85850..f5ab54f19329 100644
--- a/pkgs/servers/home-assistant/custom-components/govee-lan/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/govee-lan/default.nix
@@ -1,7 +1,10 @@
 { lib
 , buildHomeAssistantComponent
 , fetchFromGitHub
+, fetchpatch2
 , govee-led-wez
+, pytest-homeassistant-custom-component
+, pytestCheckHook
 }:
 
 buildHomeAssistantComponent {
@@ -16,19 +19,32 @@ buildHomeAssistantComponent {
     hash = "sha256-ZhrxEPBEi+Z+2ZOAQ1amhO0tqvhM6tyFQgoRIVNDtXY=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/wez/govee-lan-hass/commit/b4cecac5ae00d95c49fcfe3bbfc405cbfc5dd84c.patch";
+      hash = "sha256-+MPO4kxxE1nZ/+sIY7v8WukHMrVowgMMBVfRDw2uv8o=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace-fail "--cov=custom_components" ""
+  '';
+
   dontBuild = true;
 
   propagatedBuildInputs = [
     govee-led-wez
   ];
 
-  # enable when pytest-homeassistant-custom-component is packaged
+  # AttributeError: 'async_generator' object has no attribute 'config'
   doCheck = false;
 
-  # nativeCheckInputs = [
-  #   pytest-homeassistant-custom-component
-  #   pytestCheckHook
-  # ];
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
 
   meta = with lib; {
     description = "Control Govee lights via the LAN API from Home Assistant";
