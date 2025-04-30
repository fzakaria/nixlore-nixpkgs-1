From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] espansoPlugins.actually-all-emojis-spaces: init at 1.3.0
Date: Wed, 30 Apr 2025 21:18:35 +0000
Message-ID: <403156.patch.65baeda3cac3@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/65baeda3cac3d65b10d64965fdbfcad1a3d046cb
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../actually-all-emojis-spaces/default.nix    | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/actually-all-emojis-spaces/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/actually-all-emojis-spaces/default.nix b/pkgs/by-name/es/espanso/plugins/actually-all-emojis-spaces/default.nix
new file mode 100644
index 000000000000..e2f6b4dc1e7a
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/actually-all-emojis-spaces/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "actually-all-emojis-spaces";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "An updated package providing all v.15 emojis - fetched from unicode.org";
+    homepage = "https://github.com/jobiewong/espanso-emojis";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
