From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] espansoPlugins.combining-characters: init at 0.2.0
Date: Wed, 30 Apr 2025 21:19:01 +0000
Message-ID: <403156.patch.e180a3f42c0f@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/e180a3f42c0f75241789b154844d2a4165e5b846
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/combining-characters/default.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/combining-characters/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/combining-characters/default.nix b/pkgs/by-name/es/espanso/plugins/combining-characters/default.nix
new file mode 100644
index 000000000000..d452bbda4e90
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/combining-characters/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "combining-characters";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Modifies characters with a collection of symbols e.g.: à, â, a⃗, a̅, a⃜";
+    homepage = "https://github.com/jpmvferreira/espanso-mega-pack";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
