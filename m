From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] espansoPlugins.apple-symbols: init at 1.0.0
Date: Wed, 30 Apr 2025 21:18:42 +0000
Message-ID: <403156.patch.f41d9858ffe0@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/f41d9858ffe09473347ff877dee88519bb066875
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/apple-symbols/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/apple-symbols/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/apple-symbols/default.nix b/pkgs/by-name/es/espanso/plugins/apple-symbols/default.nix
new file mode 100644
index 000000000000..1c616f1763de
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/apple-symbols/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "apple-symbols";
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
+    description = "Few more or less Apple specific symbols often used in technical writing";
+    homepage = "https://github.com/joshjhall/espanso-apple-symbols";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
