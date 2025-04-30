From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] espansoPlugins.espanso-dice: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:20 +0000
Message-ID: <403156.patch.ae98eaadc81b@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/ae98eaadc81b50fbb3ad16daf75bb61b8e07995e
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/espanso-dice/default.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/espanso-dice/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/espanso-dice/default.nix b/pkgs/by-name/es/espanso/plugins/espanso-dice/default.nix
new file mode 100644
index 000000000000..91ad9056761e
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/espanso-dice/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "espanso-dice";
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
+    description = "Dice emulator using the espanso random function.";
+    homepage = "https://github.com/Craftidore/espanso-dice";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
