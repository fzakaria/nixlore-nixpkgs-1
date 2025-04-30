From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] espansoPlugins.excel-package: init at 1.0.0
Date: Wed, 30 Apr 2025 21:19:25 +0000
Message-ID: <403156.patch.4ed847fcbe21@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/4ed847fcbe21e91d7cbff563f106776d4e91a4c0
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/excel-package/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/excel-package/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/excel-package/default.nix b/pkgs/by-name/es/espanso/plugins/excel-package/default.nix
new file mode 100644
index 000000000000..f3a1c9047f03
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/excel-package/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "excel-package";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Useful Excel formulas";
+    homepage = "https://github.com/karbassi/espanso-package-excel";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
