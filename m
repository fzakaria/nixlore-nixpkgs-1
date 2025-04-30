From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] espansoPlugins.k8s: init at 0.1.0
Date: Wed, 30 Apr 2025 21:20:01 +0000
Message-ID: <403156.patch.aa4c179c589d@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/aa4c179c589d45378abd8996c39958de0a762f9c
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/k8s/default.nix        | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/k8s/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/k8s/default.nix b/pkgs/by-name/es/espanso/plugins/k8s/default.nix
new file mode 100644
index 000000000000..648f88f5f291
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/k8s/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "k8s";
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
+    description = "k8s shortcodes";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
