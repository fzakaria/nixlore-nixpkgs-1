From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] espansoPlugins.cht: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:59 +0000
Message-ID: <403156.patch.43199bc62f5d@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/43199bc62f5da02bfd1db281013ac50b1e0b9be1
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/cht/default.nix        | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/cht/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/cht/default.nix b/pkgs/by-name/es/espanso/plugins/cht/default.nix
new file mode 100644
index 000000000000..e6c4cea5490e
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/cht/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+  curl,
+}:
+mkEspansoPlugin {
+  pname = "cht";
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
+    description = "A package to get the code snippets from cht.sh.";
+    homepage = "https://github.com/bradyjoslin/espanso-package-cht";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
