From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] espansoPlugins.linter-control-comments: init at 0.1.0
Date: Wed, 30 Apr 2025 21:20:07 +0000
Message-ID: <403156.patch.a210926d280b@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/a210926d280b1bd2ab456f12e8f6839218320c1b
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linter-control-comments/default.nix       | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/linter-control-comments/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/linter-control-comments/default.nix b/pkgs/by-name/es/espanso/plugins/linter-control-comments/default.nix
new file mode 100644
index 000000000000..8cfff560f2a3
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/linter-control-comments/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "linter-control-comments";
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
+    description = "A collection of linter control comments (currently: Golint, Rubocop, Clippy, and Shellcheck)";
+    homepage = "https://github.com/katrinleinweber/espanso-hub/tree/package-linter-control-comments";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
