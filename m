From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] espansoPlugins.arrows: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:44 +0000
Message-ID: <403156.patch.4d4a4dad1889@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/4d4a4dad1889a6f0dbe43da59ea9074cad3265fc
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/arrows/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/arrows/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/arrows/default.nix b/pkgs/by-name/es/espanso/plugins/arrows/default.nix
new file mode 100644
index 000000000000..e1f48620e3e1
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/arrows/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "arrows";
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
+    description = "Useful arrows and dashes";
+    homepage = "https://github.com/j6k4m8/espanso-arrows";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
