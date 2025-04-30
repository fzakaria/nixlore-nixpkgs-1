From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] espansoPlugins.git-conventional-commits: init at 0.1.0
Date: Wed, 30 Apr 2025 21:19:38 +0000
Message-ID: <403156.patch.d5149d88a59f@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156/commits/d5149d88a59fbe615d27ebe3ea98a29df22892be
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-conventional-commits/default.nix      | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/es/espanso/plugins/git-conventional-commits/default.nix

diff --git a/pkgs/by-name/es/espanso/plugins/git-conventional-commits/default.nix b/pkgs/by-name/es/espanso/plugins/git-conventional-commits/default.nix
new file mode 100644
index 000000000000..16e669c23a52
--- /dev/null
+++ b/pkgs/by-name/es/espanso/plugins/git-conventional-commits/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkEspansoPlugin,
+}:
+mkEspansoPlugin {
+  pname = "git-conventional-commits";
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
+    description = "Snippets for creating conventional commits in git";
+    homepage = "https://github.com/devanlooches/espanso-git-conventional-commits";
+    maintainers = with lib.maintainers; [ delafthi ];
+  };
+}
