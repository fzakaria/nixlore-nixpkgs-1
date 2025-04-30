From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] espansoPlugins.espanso-fractions: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:21 +0000
Message-ID: <403156.patch.9bf8c5de0f17@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/9bf8c5de0f176ed0d8266a3e445904c24782f227
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/espanso-fractions/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/espanso-fractions/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/espanso-fractions/default.nix b/pkgs/by-name/es/espanso/plugins/espanso-fractions/default.nix
new file mode 100644
index 000000000000..944cfdbdd212
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/espanso-fractions/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "espanso-fractions";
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
+    description = "A package allowing you to use unicode fractions";
+    homepage = "https://github.com/apastuszak/espanso-package-fractions";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
