From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] espansoPlugins.espanso-latex: init at 0.2.1
Date: Wed, 30 Apr 2025 21:19:22 +0000
Message-ID: <403156.patch.ff6aabe2e0ff@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/ff6aabe2e0ff3e6ffb169a3261c1ec4bda4dacae
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/espanso-latex/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/espanso-latex/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/espanso-latex/default.nix b/pkgs/by-name/es/espanso/plugins/espanso-latex/default.nix
new file mode 100644
index 000000000000..74fb8558fb2c
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/espanso-latex/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "espanso-latex";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "An espanso package to convert LaTeX symbol commands to Unicode symbols.";
+    homepage = "https://github.com/zoenglinghou/espanso-latex";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
