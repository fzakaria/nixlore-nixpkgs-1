From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] espansoPlugins.gd-and-t: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:33 +0000
Message-ID: <403156.patch.1bf03b340524@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/1bf03b3405249b02efa791689eb63fdd1d11ed20
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/gd-and-t/default.nix   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/gd-and-t/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/gd-and-t/default.nix b/pkgs/by-name/es/espanso/plugins/gd-and-t/default.nix
new file mode 100644
index 000000000000..1907bf5bb2a2
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/gd-and-t/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "gd-and-t";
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
+    description = "Common GD&T symbols";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
