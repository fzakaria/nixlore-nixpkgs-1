From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] espansoPlugins.bib-generator: init at 1.0.0
Date: Wed, 30 Apr 2025 21:18:52 +0000
Message-ID: <403156.patch.63b5e1eda651@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/63b5e1eda6510e680e9a0a869dc8dc459651e9de
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/bib-generator/default.nix | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/bib-generator/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/bib-generator/default.nix b/pkgs/by-name/es/espanso/plugins/bib-generator/default.nix
new file mode 100644
index 000000000000..4eaa869ba74d
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/bib-generator/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+  python3,
+}:
+mkEspansoPlugin {
+  pname = "bib-generator";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  buildInputs = [
+    python3
+  ];
+
+  meta = {
+    description = "Generate a BibTex entry by searching through DBLP";
+    homepage = "https://github.com/Xeophon/hub/tree/main/packages/bib-generator";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
