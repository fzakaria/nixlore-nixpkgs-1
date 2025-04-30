From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] espansoPlugins.air-codes: init at 0.1.0
Date: Wed, 30 Apr 2025 21:18:37 +0000
Message-ID: <403156.patch.078a86f52756@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/078a86f52756feead839627f98465cde86eee8df
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/air-codes/default.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/air-codes/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/air-codes/default.nix b/pkgs/by-name/es/espanso/plugins/air-codes/default.nix
new file mode 100644
index 000000000000..86ae4c0a236d
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/air-codes/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "air-codes";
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
+    description = "A comprehensive package offering a database of airlines and airports' names, based on their IATA designators and codes.";
+    homepage = "https://github.com/cl3mcg/espanso-package-air-codes";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
