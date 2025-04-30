From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] espansoPlugins.autocomplete-en: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:46 +0000
Message-ID: <403156.patch.0b568488dce1@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/0b568488dce1210e35a0ba0ce2ef41faebaa1a5b
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/autocomplete-en/default.nix       | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/autocomplete-en/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/autocomplete-en/default.nix b/pkgs/by-name/es/espanso/plugins/autocomplete-en/default.nix
new file mode 100644
index 000000000000..2c754941494e
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/autocomplete-en/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "autocomplete-en";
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
+    description = "A package to autocomplete in espanso.";
+    homepage = "https://github.com/8-momo-8/autocomplete-en";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
