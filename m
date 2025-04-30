From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] espansoPlugins.calc: init at 1.0.0
Date: Wed, 30 Apr 2025 21:18:56 +0000
Message-ID: <403156.patch.fc731f7d4c2f@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/fc731f7d4c2f4120f40d5a21b553a5c562fe52f1
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/calc/default.nix       | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/calc/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/calc/default.nix b/pkgs/by-name/es/espanso/plugins/calc/default.nix
new file mode 100644
index 000000000000..e628938014f9
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/calc/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "calc";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Matches to do basic arithmetic using your shell with Espanso version 2.1.0-alpha";
+    homepage = "https://github.com/UyCode/espanso-calc-new";
+    maintainers = with lib.maintainers; [ delafthi ];
+    platforms = lib.platforms.windows;
+  };
+}
