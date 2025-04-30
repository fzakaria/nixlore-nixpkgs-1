From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] espansoPlugins.espanso-pinyin-tones: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:23 +0000
Message-ID: <403156.patch.1740e8b16ac5@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/1740e8b16ac520f2163a70e3682fbc9a6c94a43e
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/espanso-pinyin-tones/default.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/espanso-pinyin-tones/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/espanso-pinyin-tones/default.nix b/pkgs/by-name/es/espanso/plugins/espanso-pinyin-tones/default.nix
new file mode 100644
index 000000000000..7c2266e7e110
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/espanso-pinyin-tones/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "espanso-pinyin-tones";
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
+    description = "A package for typing Chinese pinyin tones";
+    homepage = "https://github.com/IdiosApps/espanso-pinyin-tones";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
