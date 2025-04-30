From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] espansoPlugins.accented-words: init at 1.1.0
Date: Wed, 30 Apr 2025 21:18:34 +0000
Message-ID: <403156.patch.9a0fadf68e1c@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/9a0fadf68e1c1b6013d7cd8057535ec1683d5c8d
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/accented-words/default.nix        | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/accented-words/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/accented-words/default.nix b/pkgs/by-name/es/espanso/plugins/accented-words/default.nix
new file mode 100644
index 000000000000..4900a7590f02
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/accented-words/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "accented-words";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Automatically accent commonly accented words and proper nouns in English.";
+    homepage = "https://github.com/joshjhall/espanso-accented-words";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
