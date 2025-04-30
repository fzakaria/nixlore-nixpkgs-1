From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] espansoPlugins.lean-symbols: init at 1.0.0
Date: Wed, 30 Apr 2025 21:20:05 +0000
Message-ID: <403156.patch.b370cb9ac6ba@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/b370cb9ac6ba86ca305a400f62c78ec67cc59f24
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/lean-symbols/default.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/lean-symbols/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/lean-symbols/default.nix b/pkgs/by-name/es/espanso/plugins/lean-symbols/default.nix
new file mode 100644
index 000000000000..905e11e9616f
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/lean-symbols/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "lean-symbols";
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
+    description = "Insert symbols like ∑ Π α → ↦  Γ etc, the same set of symbols as the VScode lean4  extension allows you to insert, using the same shortcuts. For example '\\a\\', '\\a ', '\\aTAB',  all insert α, i.e. the greek alpha. TAB denotes a single press of the tab key.
+";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
