From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] espansoPlugins.french-accents: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:31 +0000
Message-ID: <403156.patch.8c617a148704@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/8c617a1487043f73a0e0d9acc00a1097178cfdbd
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/french-accents/default.nix        | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/french-accents/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/french-accents/default.nix b/pkgs/by-name/es/espanso/plugins/french-accents/default.nix
new file mode 100644
index 000000000000..f16558c92336
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/french-accents/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "french-accents";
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
+    description = "A package to type French with a non-French keyboard layout. It works by replacing keywords like e' with é.";
+    homepage = "https://github.com/ottopiramuthu/espanso-package-example";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
