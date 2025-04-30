From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] espansoPlugins.logic-symbols: init at 0.1.0
Date: Wed, 30 Apr 2025 21:20:09 +0000
Message-ID: <403156.patch.ad51e72f9fae@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/ad51e72f9fae2b1b53e7b5590aa337aca717c56a
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/logic-symbols/default.nix | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/logic-symbols/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/logic-symbols/default.nix b/pkgs/by-name/es/espanso/plugins/logic-symbols/default.nix
new file mode 100644
index 000000000000..6153aeb39165
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/logic-symbols/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "logic-symbols";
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
+    description = "Commonly used symbols in predicate logic and boolean algebra.";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
