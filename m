From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] yaziPlugins.lazygit: init at 0-unstable-2025-03-31
Date: Sat, 12 Apr 2025 00:17:45 +0000
Message-ID: <398038.patch.60e56030b920@nixpkgs.nixlore.dev>
In-Reply-To: <398038@nixpkgs.nixlore.dev>
References: <398038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398038/commits/60e56030b92007fa0aef649ba497aead04346fba
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/lazygit/default.nix       | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/lazygit/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/lazygit/default.nix b/pkgs/by-name/ya/yazi/plugins/lazygit/default.nix
new file mode 100644
index 000000000000..c837eebcfdc3
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/lazygit/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "lazygit.yazi";
+  version = "0-unstable-2025-03-31";
+
+  src = fetchFromGitHub {
+    owner = "Lil-Dank";
+    repo = "lazygit.yazi";
+    rev = "7a08a0988c2b7481d3f267f3bdc58080e6047e7d";
+    hash = "sha256-OJJPgpSaUHYz8a9opVLCds+VZsK1B6T+pSRJyVgYNy8=";
+  };
+
+  meta = {
+    description = "Lazygit plugin for yazi.";
+    homepage = "https://github.com/Lil-Dank/lazygit.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
