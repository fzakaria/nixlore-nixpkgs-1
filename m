From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] espansoPlugins.ip: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:52 +0000
Message-ID: <403156.patch.12a5dc33d50b@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/12a5dc33d50b00cc66d6dfd74795a444eb02ba78
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/es/espanso/plugins/ip/default.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/ip/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/ip/default.nix b/pkgs/by-name/es/espanso/plugins/ip/default.nix
new file mode 100644
index 000000000000..db2ed281ecd9
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/ip/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+  dig,
+}:
+mkEspansoPlugin {
+  pname = "ip";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  buildInputs = [ dig ];
+
+  meta = {
+    description = "Display your public IP with :ip ( Linux only )";
+    homepage = "https://github.com/profy12/espanso-package-ip";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
