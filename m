From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.miraie: init at 1.1.6
Date: Fri, 04 Jul 2025 18:38:15 +0000
Message-ID: <422479.patch.8a16a2522b4c@nixpkgs.nixlore.dev>
In-Reply-To: <422479@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479/commits/8a16a2522b4c42e9edc9a0c215c294b347c1e559
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/miraie/package.nix      | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/miraie/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/miraie/package.nix b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
new file mode 100644
index 000000000000..92d11cb020b0
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  miraie-ac,
+  aiomqtt,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "rkzofficial";
+  domain = "miraie";
+  version = "1.1.6";
+
+  src = fetchFromGitHub {
+    owner = "rkzofficial";
+    repo = "ha-miraie-ac";
+    tag = "v${version}";
+    hash = "sha256-5VpLfTKOLdx8P693jaW4o79CH2NKkgkgl7ai+I6JRQs=";
+  };
+
+  dependencies = [
+    miraie-ac
+    aiomqtt
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/rkzofficial/ha-miraie-ac/releases/tag/v${version}";
+    description = "Home Assistant component for Miraie ACs";
+    homepage = "https://github.com/rkzofficial/ha-miraie-ac";
+    maintainers = with lib.maintainers; [ ananthb ];
+    license = lib.licenses.asl20;
+  };
+}
