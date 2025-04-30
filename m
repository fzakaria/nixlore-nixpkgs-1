From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] espansoPlugins.expand-contractions-en: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:26 +0000
Message-ID: <403156.patch.20f9890a8f7c@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/20f9890a8f7c3eb75b5710e8736ed252c8613298
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../expand-contractions-en/default.nix        | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/expand-contractions-en/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/expand-contractions-en/default.nix b/pkgs/by-name/es/espanso/plugins/expand-contractions-en/default.nix
new file mode 100644
index 000000000000..fceed90a32b1
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/expand-contractions-en/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "expand-contractions-en";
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
+    description = "Expand English contractions";
+    homepage = "https://github.com/lewisblackburn/hub/tree/main/packages/expand-contractions-en";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
