From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] espansoPlugins.docker-compose: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:12 +0000
Message-ID: <403156.patch.43fc0c1dfbcd@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/43fc0c1dfbcd045993aeef7ac8d193dd6c0b6d6f
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/docker-compose/default.nix        | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/docker-compose/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/docker-compose/default.nix b/pkgs/by-name/es/espanso/plugins/docker-compose/default.nix
new file mode 100644
index 000000000000..58d596be795a
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/docker-compose/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "docker-compose";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Docker compose command";
+    homepage = "https://github.com/Jazys/espanso-docker-compose";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
