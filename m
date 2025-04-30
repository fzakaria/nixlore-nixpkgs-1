From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] espansoPlugins.alt-codes: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:40 +0000
Message-ID: <403156.patch.85f664857706@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/85f664857706daa21c8d1f5a4d01846cb2f432fb
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/alt-codes/default.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/alt-codes/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/alt-codes/default.nix b/pkgs/by-name/es/espanso/plugins/alt-codes/default.nix
new file mode 100644
index 000000000000..15bec2a4c234
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/alt-codes/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "alt-codes";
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
+    description = "Use Windows Alt codes with Espanso.";
+    homepage = "https://github.com/TheLastZombie/espanso-package-alt-codes";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
