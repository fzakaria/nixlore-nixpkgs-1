From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] espansoPlugins.basic-emojis: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:48 +0000
Message-ID: <403156.patch.3d5f243446ee@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/3d5f243446eef0b6dec084184dd54099a3f82a44
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/basic-emojis/default.nix  | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/basic-emojis/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/basic-emojis/default.nix b/pkgs/by-name/es/espanso/plugins/basic-emojis/default.nix
new file mode 100644
index 000000000000..bf1f611332c1
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/basic-emojis/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "basic-emojis";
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
+    description = "A package to include some basic emojis in espanso.";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
