From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] espansoPlugins.greetings-english: init at 0.2.0
Date: Wed, 30 Apr 2025 21:19:45 +0000
Message-ID: <403156.patch.bcf7f49e72c2@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/bcf7f49e72c2a9c8c9d200b82432fcdab4d921a5
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/greetings-english/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/greetings-english/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/greetings-english/default.nix b/pkgs/by-name/es/espanso/plugins/greetings-english/default.nix
new file mode 100644
index 000000000000..e3df9f49b8dc
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/greetings-english/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "greetings-english";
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
+    description = "A few greeting snippets";
+    homepage = "https://github.com/espanso/hub/tree/main/packages/greetings-english/0.2.0";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
