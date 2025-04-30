From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] espansoPlugins.brand-names: init at 1.0.2
Date: Wed, 30 Apr 2025 21:18:54 +0000
Message-ID: <403156.patch.fc4e8f1a2e1a@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/fc4e8f1a2e1a4b5e11c5f461ac44fc51431f9bbb
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/brand-names/default.nix   | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/brand-names/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/brand-names/default.nix b/pkgs/by-name/es/espanso/plugins/brand-names/default.nix
new file mode 100644
index 000000000000..6e7b24d9cd40
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/brand-names/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "brand-names";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Automatically capitalize common brand and product names.";
+    homepage = "https://github.com/joshjhall/espanso-brand-names";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
