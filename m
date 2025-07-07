From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.midea_ac: enable tests
Date: Mon, 07 Jul 2025 01:48:48 +0000
Message-ID: <423072.patch.38999c784e96@nixpkgs.nixlore.dev>
In-Reply-To: <423072@nixpkgs.nixlore.dev>
References: <423072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423072/commits/38999c784e9631c2aab57feb993accf2b5adaaae
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/midea_ac/package.nix  | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
index dc3c0e0cf308..8f42c65a28ec 100644
--- a/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/midea_ac/package.nix
@@ -3,6 +3,8 @@
   buildHomeAssistantComponent,
   fetchFromGitHub,
   msmart-ng,
+  pytestCheckHook,
+  pytest-homeassistant-custom-component,
 }:
 
 buildHomeAssistantComponent rec {
@@ -19,6 +21,11 @@ buildHomeAssistantComponent rec {
 
   dependencies = [ msmart-ng ];
 
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/mill1000/midea-ac-py/releases/tag/${src.tag}";
     description = "Home Assistant custom integration to control Midea (and associated brands) air conditioners via LAN";
