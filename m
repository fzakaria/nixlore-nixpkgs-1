From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.daikin_onecta: init at 4.2.2
Date: Sun, 22 Dec 2024 11:18:35 +0000
Message-ID: <367349.patch.edb4af37d9ea@nixpkgs.nixlore.dev>
In-Reply-To: <367349@nixpkgs.nixlore.dev>
References: <367349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367349/commits/edb4af37d9ea56a28bdf9912d179d0fee475f96b
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../daikin_onecta/package.nix                 | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/daikin_onecta/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/daikin_onecta/package.nix b/pkgs/servers/home-assistant/custom-components/daikin_onecta/package.nix
new file mode 100644
index 000000000000..c914a1f02079
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/daikin_onecta/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "jwillemsen";
+  domain = "daikin_onecta";
+  version = "4.2.2";
+
+  src = fetchFromGitHub {
+    owner = "jwillemsen";
+    repo = "daikin_onecta";
+    tag = "v${version}";
+    hash = "sha256-kjFBy+Nq9aQSsmvzWT2Wy/BwMpyd8GdgSXIrp44cMnA=";
+  };
+
+  meta = {
+    changelog = "https://github.com/jwillemsen/daikin_onecta/tag/v${version}";
+    description = "Home Assistant Integration for devices supported by the Daikin Onecta App";
+    homepage = "https://github.com/jwillemsen/daikin_onecta";
+    maintainers = with lib.maintainers; [ dandellion ];
+    license = lib.licenses.gpl3Only;
+  };
+}
