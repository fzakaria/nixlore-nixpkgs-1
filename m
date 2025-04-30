From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] espansoPlugins.better-turkish: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:50 +0000
Message-ID: <403156.patch.777ce1ee9efd@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/777ce1ee9efd0326411da0098d2408678b59e2d8
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/better-turkish/default.nix        | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/better-turkish/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/better-turkish/default.nix b/pkgs/by-name/es/espanso/plugins/better-turkish/default.nix
new file mode 100644
index 000000000000..13d3428c7548
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/better-turkish/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "better-turkish";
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
+    description = "A package that provides (opinionatedly) intuitive triggers for the accented letters in the Turkish alphabet.";
+    homepage = "https://github.com/inan-hira/espanso-hub";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
