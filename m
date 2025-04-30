From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] espansoPlugins.html-colors: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:48 +0000
Message-ID: <403156.patch.a64358dac962@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/a64358dac9620c53651a95640e1d63415a1f3dc5
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/html-colors/default.nix   | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/html-colors/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/html-colors/default.nix b/pkgs/by-name/es/espanso/plugins/html-colors/default.nix
new file mode 100644
index 000000000000..5acbb6a4b2e6
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/html-colors/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "html-colors";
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
+    description = "HTML color codes in hex and RGB formats.";
+    homepage = "https://github.com/danielvartan/html-colors";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
