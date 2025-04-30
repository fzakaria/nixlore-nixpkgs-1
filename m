From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] espansoPlugins.english-lorem: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:19 +0000
Message-ID: <403156.patch.bf1c1815c18f@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/bf1c1815c18f125492c84fa15adfcb5e06ca8d50
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/english-lorem/default.nix | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/english-lorem/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/english-lorem/default.nix b/pkgs/by-name/es/espanso/plugins/english-lorem/default.nix
new file mode 100644
index 000000000000..c0c07ac0bd0c
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/english-lorem/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "english-lorem";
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
+    description = "Lorem ipsum sentences and paragraphs generator but in English!";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
