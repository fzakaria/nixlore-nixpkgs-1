From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] espansoPlugins.kubernetes: init at 0.1.0
Date: Wed, 30 Apr 2025 21:20:04 +0000
Message-ID: <403156.patch.ae24d992ce39@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/ae24d992ce39f2a17cc89a444cd1f67a86630e5d
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/kubernetes/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/kubernetes/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/kubernetes/default.nix b/pkgs/by-name/es/espanso/plugins/kubernetes/default.nix
new file mode 100644
index 000000000000..799e9b97c25d
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/kubernetes/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "kubernetes";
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
+    description = "Kubernetes manifests";
+    homepage = "https://github.com/QJoly/espanso-kubernetes";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
