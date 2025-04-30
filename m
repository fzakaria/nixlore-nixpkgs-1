From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] espansoPlugins.greek-letters-alt: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:42 +0000
Message-ID: <403156.patch.fe1cdc2f455b@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/fe1cdc2f455b635037bcbc5280ff210925818528
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/greek-letters-alt/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/greek-letters-alt/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/greek-letters-alt/default.nix b/pkgs/by-name/es/espanso/plugins/greek-letters-alt/default.nix
new file mode 100644
index 000000000000..0238f25f5d44
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/greek-letters-alt/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "greek-letters-alt";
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
+    description = "Expand :[letter name] to the corresponding greek letter. The first character determines the letter case";
+    homepage = "https://github.com/Su-Well/espanso-package-greek-letters";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
