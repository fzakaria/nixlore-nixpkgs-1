From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] espansoPlugins.german-plz: init at 0.1.1
Date: Wed, 30 Apr 2025 21:19:35 +0000
Message-ID: <403156.patch.45cdc653abbd@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/45cdc653abbd3cced7f2f008171d8e959a96d228
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/german-plz/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/german-plz/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/german-plz/default.nix b/pkgs/by-name/es/espanso/plugins/german-plz/default.nix
new file mode 100644
index 000000000000..5e5822c3c8e9
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/german-plz/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "german-plz";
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
+    description = "A package containing the german Postleitzahlen.";
+    homepage = "https://github.com/cyberfux/german-plz";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
