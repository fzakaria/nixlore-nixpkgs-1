From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] espansoPlugins.calc-macos: init at 0.1.1
Date: Wed, 30 Apr 2025 21:18:55 +0000
Message-ID: <403156.patch.b859424f4b77@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/b859424f4b77d549a4d441cf051205532756d7e2
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/calc-macos/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/calc-macos/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/calc-macos/default.nix b/pkgs/by-name/es/espanso/plugins/calc-macos/default.nix
new file mode 100644
index 000000000000..1303860fd15c
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/calc-macos/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "calc-macos";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Espanso package for doing basic arithmetic in the shell.";
+    maintainers = with lib.maintainers; [ delafthi ];
+    platforms = lib.platforms.darwin;
+  };
+}
