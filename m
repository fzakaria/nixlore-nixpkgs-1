From: "Felipe Pinto" <felipealexandrepinto@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.torrent-preview: init at 0-unstable-2025-05-22
Date: Thu, 22 May 2025 23:28:51 +0000
Message-ID: <409954.patch.497bdf608332@nixpkgs.nixlore.dev>
In-Reply-To: <409954@nixpkgs.nixlore.dev>
References: <409954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409954/commits/497bdf608332af68d076dfcb43c839cac4153d3e
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yazi/plugins/torrent-preview/default.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/torrent-preview/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/torrent-preview/default.nix b/pkgs/by-name/ya/yazi/plugins/torrent-preview/default.nix
new file mode 100644
index 000000000000..3e42dd3052aa
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/torrent-preview/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "torrent-preview.yazi";
+  version = "0-unstable-2025-05-22";
+
+  src = fetchFromGitHub {
+    owner = "kirasok";
+    repo = "torrent-preview.yazi";
+    rev = "4ca5996a8264457cbefff8e430acfca4900a0453";
+    hash = "sha256-vaeOdNa56wwzBV6DgJjprRlrAcz2yGUYsOveTJKFv6M=";
+  };
+
+  meta = {
+    description = "Yazi plugin to preview bittorrent files";
+    homepage = "https://github.com/kirasok/torrent-preview.yazi";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ felipe-9 ];
+  };
+}
