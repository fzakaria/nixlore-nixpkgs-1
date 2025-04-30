From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] espansoPlugins.form-list: init at 0.2.1
Date: Wed, 30 Apr 2025 21:19:30 +0000
Message-ID: <403156.patch.92bd8dd65698@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/92bd8dd65698fc5a238dbd9fa32e3da93a470992
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/form-list/default.nix  | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/form-list/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/form-list/default.nix b/pkgs/by-name/es/espanso/plugins/form-list/default.nix
new file mode 100644
index 000000000000..058194dd3471
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/form-list/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "form-list";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "Uses a CSV to present a list of links and then pastes the chosen URL.";
+    homepage = "https://github.com/smeech";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
