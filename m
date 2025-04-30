From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] espansoPlugins.hax: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:47 +0000
Message-ID: <403156.patch.743ed732be0a@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/743ed732be0a21846c8642c7242cd049d35313c9
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/hax/default.nix        | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/hax/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/hax/default.nix b/pkgs/by-name/es/espanso/plugins/hax/default.nix
new file mode 100644
index 000000000000..8b17bd6af997
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/hax/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "hax";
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
+    description = "Penetration testing utilities and replacements";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
