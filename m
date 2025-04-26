From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.rsync: init at
Date: Sat, 26 Apr 2025 21:51:08 +0000
Message-ID: <402145.patch.ebbed5e4f1e8@nixpkgs.nixlore.dev>
In-Reply-To: <402145@nixpkgs.nixlore.dev>
References: <402145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402145/commits/ebbed5e4f1e8ade17ebc19bea78091d58fae7835
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ya/yazi/plugins/rsync/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/rsync/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
new file mode 100644
index 000000000000..349d06f38b9a
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "rsync.yazi";
+  version = "0-unstable-2025-04-12";
+  src = fetchFromGitHub {
+    owner = "GianniBYoung";
+    repo = "rsync.yazi";
+    rev = "ed7b7f9de971ecd8376d7ccb7a6d0d6f979c1dcb";
+    hash = "sha256-xAhkDTNi0MjHqESKk8j60WABYvaF7NElO2W/rsL2w2Y=";
+  };
+
+  meta = {
+    description = "Simple rsync plugin for yazi file manager";
+    homepage = "https://github.com/GianniBYoung/rsync.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ teto ];
+  };
+}
