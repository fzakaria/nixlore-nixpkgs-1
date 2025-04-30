From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] espansoPlugins.git: init at 0.2.0
Date: Wed, 30 Apr 2025 21:19:39 +0000
Message-ID: <403156.patch.c7d89b1cf9f1@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/c7d89b1cf9f165878374730e31d5056f32432eeb
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../es/espanso/plugins/git/default.nix        | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/git/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/git/default.nix b/pkgs/by-name/es/espanso/plugins/git/default.nix
new file mode 100644
index 000000000000..470d68a6432c
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/git/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "git";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "espanso";
+    repo = "hub";
+    rev = "d62bde95fc6f6cf90d4c23ee243922037c053def";
+    hash = "sha256-1cPtknrIi+9uTQt0pMaOBnY3C1GAGXPAA4fIgBh5Wgs=";
+  };
+
+  meta = {
+    description = "A package of the most common and important Git commands. Become faster with the Git CLI.";
+    homepage = "https://github.com/angelorpt/espanso-git";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
