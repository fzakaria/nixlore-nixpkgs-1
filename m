From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] espansoPlugins.mac-symbols: init at 0.1.1
Date: Wed, 30 Apr 2025 21:20:12 +0000
Message-ID: <403156.patch.1072b813effe@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/1072b813effe009beac969cf1e7b6c2731e65621
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/mac-symbols/default.nix   | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/mac-symbols/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/mac-symbols/default.nix b/pkgs/by-name/es/espanso/plugins/mac-symbols/default.nix
new file mode 100644
index 000000000000..58de41483f16
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/mac-symbols/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "mac-symbols";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Display common Mac symbols like ⌘ and ⌥";
+    homepage = "https://github.com/lifesign/espanso-mac-symbols";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
