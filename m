From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] espansoPlugins.icd10-codes-2025: init at 1.0.0
Date: Wed, 30 Apr 2025 21:19:51 +0000
Message-ID: <403156.patch.7e00f48635ee@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/7e00f48635ee768717c32781affc9526b01b106c
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/icd10-codes-2025/default.nix      | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/icd10-codes-2025/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/icd10-codes-2025/default.nix b/pkgs/by-name/es/espanso/plugins/icd10-codes-2025/default.nix
new file mode 100644
index 000000000000..858487fce49e
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/icd10-codes-2025/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "icd10-codes-2025";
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
+    description = "Transforms ICD10 codes to their detailed descriptions.";
+    homepage = "https://github.com/spklk/hub/tree/main";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
