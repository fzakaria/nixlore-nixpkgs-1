From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] espansoPlugins.arrows-and-pointers: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:43 +0000
Message-ID: <403156.patch.c99c84b6fd61@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/c99c84b6fd6105b68497ce71ea02600d881c44ad
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/arrows-and-pointers/default.nix   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/arrows-and-pointers/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/arrows-and-pointers/default.nix b/pkgs/by-name/es/espanso/plugins/arrows-and-pointers/default.nix
new file mode 100644
index 000000000000..b1a6b14de2fd
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/arrows-and-pointers/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "arrows-and-pointers";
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
+    description = "expanded set of arrows and pointers";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
