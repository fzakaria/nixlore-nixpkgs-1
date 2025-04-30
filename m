From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] espansoPlugins.frontend-snippets: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:32 +0000
Message-ID: <403156.patch.300c56c3aa15@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/300c56c3aa159aa3e9ce8f85e573b68d58c42c4a
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/frontend-snippets/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/frontend-snippets/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/frontend-snippets/default.nix b/pkgs/by-name/es/espanso/plugins/frontend-snippets/default.nix
new file mode 100644
index 000000000000..63e0592e077d
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/frontend-snippets/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "frontend-snippets";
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
+    description = "A simple package to make frontend development easier regardless of IDE.";
+    homepage = "https://github.com/irasanchez/frontend-snippets";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
