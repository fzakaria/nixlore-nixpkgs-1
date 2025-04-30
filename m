From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] espansoPlugins.common-latex: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:02 +0000
Message-ID: <403156.patch.fe2abc0ed208@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/fe2abc0ed2080b8e5595665c2f1c030cae2cb4b1
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/common-latex/default.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/common-latex/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/common-latex/default.nix b/pkgs/by-name/es/espanso/plugins/common-latex/default.nix
new file mode 100644
index 000000000000..433d040839f7
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/common-latex/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "common-latex";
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
+    description = "A simple Latex snippets for basic math";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
