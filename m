From: "Stefan Wiehler" <me@sephalon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant-custom-components.benqprojector: init at 0.1.3
Date: Fri, 25 Apr 2025 13:01:10 +0000
Message-ID: <401747.patch.07d62fef1aa3@nixpkgs.nixlore.dev>
In-Reply-To: <401747@nixpkgs.nixlore.dev>
References: <401747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401747/commits/07d62fef1aa3b758dc0455d991bdccf637ac6628
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 27eab49a9e7538ba33dbab889d6860f5b917c6ab)
---
 .../home-automation/home-assistant.nix        |  1 +
 .../benqprojector/package.nix                 | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/benqprojector/package.nix

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index afd233d9efe4..aed1a3ce0439 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -718,6 +718,7 @@ in
 
             # Custom components, maintained manually.
             "amshan"
+            "benqprojector"
           ];
         in
         {
diff --git a/pkgs/servers/home-assistant/custom-components/benqprojector/package.nix b/pkgs/servers/home-assistant/custom-components/benqprojector/package.nix
new file mode 100644
index 000000000000..2ae968131d14
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/benqprojector/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  benqprojector,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "rrooggiieerr";
+  domain = "benqprojector";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "homeassistant-benqprojector";
+    tag = version;
+    hash = "sha256-iAFmXL10QqudECsS9u9w7KBETzu9aWCg1EBbFR1ff+o=";
+  };
+
+  dependencies = [ benqprojector ];
+
+  meta = rec {
+    description = "Home Assistant integration for BenQ projectors";
+    homepage = "https://github.com/rrooggiieerr/homeassistant-benqprojector";
+    changelog = "${homepage}/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sephalon ];
+  };
+}
