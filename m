From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] espansoPlugins.ip64: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:53 +0000
Message-ID: <403156.patch.5f0a09bf0466@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/5f0a09bf0466974218a815f6f4dbfe39b7ac05e4
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/ip64/default.nix       | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/ip64/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/ip64/default.nix b/pkgs/by-name/es/espanso/plugins/ip64/default.nix
new file mode 100644
index 000000000000..0abde2eb9ffd
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/ip64/default.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+  curl,
+}:
+mkEspansoPlugin {
+  pname = "ip64";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  buildInputs = [ curl ];
+
+  meta = {
+    description = "Replace :ipv4 with your external IPv4 and :ip6 with your IPv6 (Linux and MacOS)";
+    homepage = "https://github.com/tweinreich/espanso-package-ip64";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
