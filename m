From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] espansoPlugins.github-emojis-latest: init at 1.0.0
Date: Wed, 30 Apr 2025 21:19:40 +0000
Message-ID: <403156.patch.a69ffb24de25@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/a69ffb24de2544fdacbe34e0bc19715ab63a10f6
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/github-emojis-latest/default.nix  | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/github-emojis-latest/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/github-emojis-latest/default.nix b/pkgs/by-name/es/espanso/plugins/github-emojis-latest/default.nix
new file mode 100644
index 000000000000..ee4874513433
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/github-emojis-latest/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "github-emojis-latest";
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
+    description = "A package that provides the latest emojis supported by GitHub";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
