From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] espansoPlugins.lower-upper: init at 0.1.0
Date: Wed, 30 Apr 2025 21:20:11 +0000
Message-ID: <403156.patch.2a0a5d249fbc@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/2a0a5d249fbc43a73b42106dc488f6370a96dc9f
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../espanso/plugins/lower-upper/default.nix   | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/lower-upper/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/lower-upper/default.nix b/pkgs/by-name/es/espanso/plugins/lower-upper/default.nix
new file mode 100644
index 000000000000..872d3b79420f
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/lower-upper/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "lower-upper";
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
+    description = "A simple package to convert clipboard content to lower case or UPPER case. (UNIX only)";
+    homepage = "https://github.com/anthonygraignic/espanso-package-lower-upper";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
