From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] espansoPlugins.dadjoke: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:07 +0000
Message-ID: <403156.patch.d8da4aab7f12@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/d8da4aab7f12ebefb7acd8dbcccd618ee91ebaba
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/dadjoke/default.nix    | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/dadjoke/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/dadjoke/default.nix b/pkgs/by-name/es/espanso/plugins/dadjoke/default.nix
new file mode 100644
index 000000000000..378d99a56ac1
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/dadjoke/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+  curl,
+}:
+mkEspansoPlugin {
+  pname = "dadjoke";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  buildInputs = [ curl ];
+
+  meta = {
+    description = "A random dad joke every time";
+    homepage = "https://github.com/ivanovyordan/espanso-package-dadjoke";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
