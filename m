From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] espansoPlugins.drug-names: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:15 +0000
Message-ID: <403156.patch.98a77379c82f@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/98a77379c82ff31e389bb84b780284537403d71d
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/drug-names/default.nix | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/drug-names/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/drug-names/default.nix b/pkgs/by-name/es/espanso/plugins/drug-names/default.nix
new file mode 100644
index 000000000000..deb6104f1279
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/drug-names/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "drug-names";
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
+    description = "A quick autocompleteion which contains all US brand and generic drug names as of July 2022. Sourced from RxTerms202207";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
