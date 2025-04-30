From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] espansoPlugins.get-ip: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:37 +0000
Message-ID: <403156.patch.6b1187870791@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/6b1187870791cdc2d2be246750b668ad84bdccef
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/get-ip/default.nix     | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/get-ip/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/get-ip/default.nix b/pkgs/by-name/es/espanso/plugins/get-ip/default.nix
new file mode 100644
index 000000000000..a8df45d5a6e2
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/get-ip/default.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+  curl,
+}:
+mkEspansoPlugin {
+  pname = "get-ip";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  buildInputs = [
+    curl
+  ];
+
+  meta = {
+    description = "A espanso package to get IP address";
+    homepage = "https://github.com/yogeshbatra/espanso-get-ip-pack";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
