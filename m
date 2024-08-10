From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.volkswagen_we_connect_id: init at 0.2.0
Date: Sat, 10 Aug 2024 16:29:45 +0000
Message-ID: <333723.patch.b6eb36b253a8@nixpkgs.nixlore.dev>
In-Reply-To: <333723@nixpkgs.nixlore.dev>
References: <333723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333723/commits/b6eb36b253a80b2ac5e793f14f8c48bab333bec7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/default.nix             |  2 ++
 .../volkswagen_we_connect_id/default.nix      | 36 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/default.nix b/pkgs/servers/home-assistant/custom-components/default.nix
index 8d573010cf9a..74393821e347 100644
--- a/pkgs/servers/home-assistant/custom-components/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/default.nix
@@ -60,6 +60,8 @@
 
   tuya_local = callPackage ./tuya_local {};
 
+  volkswagen_we_connect_id = callPackage ./volkswagen_we_connect_id { };
+
   volkswagencarnet = callPackage ./volkswagencarnet { };
 
   waste_collection_schedule = callPackage ./waste_collection_schedule {};
diff --git a/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/default.nix b/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/default.nix
new file mode 100644
index 000000000000..b87b8c7aa738
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/volkswagen_we_connect_id/default.nix
@@ -0,0 +1,36 @@
+{
+  ascii-magic,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  lib,
+  weconnect,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "mitch-dc";
+  domain = "volkswagen_we-connect_id";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "volkswagen_we_connect_id";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Pmx1jXWXYta/kY51Ih1YRB+QeIfklVvBKcUYU5bHbsQ=";
+  };
+
+  dependencies = [
+    ascii-magic
+    weconnect
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/mitch-dc/volkswagen_we_connect_id/releases/tag/v${version}";
+    description = "Statistics from the Volkswagen ID API";
+    homepage = "https://github.com/mitch-dc/volkswagen_we_connect_id";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
