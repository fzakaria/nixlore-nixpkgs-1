From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] espansoPlugins.foreign-greetings: init at 1.0.0
Date: Wed, 30 Apr 2025 21:19:28 +0000
Message-ID: <403156.patch.ecbbdbfb3ce7@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/ecbbdbfb3ce78b8b3c43cef9d3e9920176414974
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/foreign-greetings/default.nix     | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/foreign-greetings/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/foreign-greetings/default.nix b/pkgs/by-name/es/espanso/plugins/foreign-greetings/default.nix
new file mode 100644
index 000000000000..12c307fb65eb
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/foreign-greetings/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "foreign-greetings";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "🌐 Espanso package to easy say Hi in different languages";
+    homepage = "https://github.com/kopach/espanso-package-foreign-greetings#readme";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
