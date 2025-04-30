From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] espansoPlugins.html-utils-package: init at 2.0.1
Date: Wed, 30 Apr 2025 21:19:49 +0000
Message-ID: <403156.patch.07b8884e83ae@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/07b8884e83ae7613296687a0b73f06242c04c553
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/html-utils-package/default.nix    | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/html-utils-package/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/html-utils-package/default.nix b/pkgs/by-name/es/espanso/plugins/html-utils-package/default.nix
new file mode 100644
index 000000000000..87d324aed883
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/html-utils-package/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "html-utils-package";
+  version = "2.0.1";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "A simple package to make coding in HTML5 easier.";
+    homepage = "https://github.com/woodenbell/html-utils-package";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
