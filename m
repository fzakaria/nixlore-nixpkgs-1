From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] espansoPlugins.better-typography: init at 0.1.3
Date: Wed, 30 Apr 2025 21:18:51 +0000
Message-ID: <403156.patch.f853090b6ad4@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/f853090b6ad48f694aa2ab8295b344fbf3451e50
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/better-typography/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/better-typography/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/better-typography/default.nix b/pkgs/by-name/es/espanso/plugins/better-typography/default.nix
new file mode 100644
index 000000000000..8ada3a1e255d
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/better-typography/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "better-typography";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "A package to help convert quotes into smart quotes.";
+    homepage = "https://github.com/jwliles/better-typography";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
