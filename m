From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] espansoPlugins.foreign-thanks: init at 1.1.0
Date: Wed, 30 Apr 2025 21:19:29 +0000
Message-ID: <403156.patch.a47f31dde84f@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/a47f31dde84f0edccefb05a996b5d7f387e74c87
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/foreign-thanks/default.nix        | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/foreign-thanks/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/foreign-thanks/default.nix b/pkgs/by-name/es/espanso/plugins/foreign-thanks/default.nix
new file mode 100644
index 000000000000..39dad032aca0
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/foreign-thanks/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "foreign-thanks";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "🌐 Espanso package to easy say Thanks in different languages";
+    homepage = "https://github.com/kopach/espanso-package-foreign-thanks#readme";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
