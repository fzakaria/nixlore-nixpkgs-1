From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] espansoPlugins.german-accents: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:34 +0000
Message-ID: <403156.patch.7b907f76a217@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/7b907f76a21770942fc7dd775d0df29610fbfc5d
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/german-accents/default.nix        | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/german-accents/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/german-accents/default.nix b/pkgs/by-name/es/espanso/plugins/german-accents/default.nix
new file mode 100644
index 000000000000..f65a56d58cee
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/german-accents/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "german-accents";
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
+    description = "Include German Accents substitutions to espanso";
+    homepage = "https://github.com/puven12/espanso-german-accents";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
