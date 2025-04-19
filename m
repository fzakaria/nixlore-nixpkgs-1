From: "Stefan Wiehler" <me@sephalon.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.sun2: init at 3.3.5
Date: Sat, 19 Apr 2025 20:15:06 +0000
Message-ID: <400165.patch.f5e2ecd1196a@nixpkgs.nixlore.dev>
In-Reply-To: <400165@nixpkgs.nixlore.dev>
References: <400165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400165/commits/f5e2ecd1196af2795f278d34ff294cf3b87b431b
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/sun2/package.nix        | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/sun2/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/sun2/package.nix b/pkgs/servers/home-assistant/custom-components/sun2/package.nix
new file mode 100644
index 000000000000..b707d666ee26
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/sun2/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "pnbruckner";
+  domain = "sun2";
+  version = "3.3.5";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha-sun2";
+    tag = version;
+    hash = "sha256-aR9tQw1d64RWuwc9QLhTP0z4TdaKeRfN0p7lMdWUpgw=";
+  };
+
+  meta = rec {
+    description = "Home Assistant Sun2 sensor";
+    homepage = "https://github.com/pnbruckner/ha-sun2";
+    changelog = "${homepage}/releases/tag/${version}";
+    maintainers = with lib.maintainers; [ sephalon ];
+    license = lib.licenses.unlicense;
+  };
+}
