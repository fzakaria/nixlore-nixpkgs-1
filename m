From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] espansoPlugins.base64-encoder-decoder: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:47 +0000
Message-ID: <403156.patch.504fdd57a73b@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/504fdd57a73b0ca1f371dbb6ed265d5ff18b133f
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../base64-encoder-decoder/default.nix        | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/base64-encoder-decoder/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/base64-encoder-decoder/default.nix b/pkgs/by-name/es/espanso/plugins/base64-encoder-decoder/default.nix
new file mode 100644
index 000000000000..4310e303c1a2
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/base64-encoder-decoder/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "base64-encoder-decoder";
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
+    description = "Espanso package for encode and decode clipboard content";
+    homepage = "https://github.com/WernerLuiz92/espanso-packages";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
