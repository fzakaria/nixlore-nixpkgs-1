From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] espansoPlugins.lorem: init at 0.1.0
Date: Wed, 30 Apr 2025 21:20:10 +0000
Message-ID: <403156.patch.4ceefe4f9320@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/4ceefe4f932076e9ab6538ce971fc3fe7250bee0
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/lorem/default.nix      | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/lorem/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/lorem/default.nix b/pkgs/by-name/es/espanso/plugins/lorem/default.nix
new file mode 100644
index 000000000000..7d7433357d72
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/lorem/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "lorem";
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
+    description = "Lorem ipsum sentences and paragraphs generator.";
+    homepage = "https://github.com/atika/espanso-lorem";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
