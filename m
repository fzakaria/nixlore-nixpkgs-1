From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] yaziPlugins.time-travel: init at 0-unstable-2025-03-02
Date: Sat, 12 Apr 2025 00:17:43 +0000
Message-ID: <398038.patch.21fe06f8a80d@nixpkgs.nixlore.dev>
In-Reply-To: <398038@nixpkgs.nixlore.dev>
References: <398038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398038/commits/21fe06f8a80d86c948b8cb1005413d6c1138a83e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/time-travel/default.nix   | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/time-travel/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix b/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix
new file mode 100644
index 000000000000..16d2f2cf8802
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/time-travel/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "time-travel.yazi";
+  version = "0-unstable-2025-03-02";
+
+  src = fetchFromGitHub {
+    owner = "iynaix";
+    repo = "time-travel.yazi";
+    rev = "7e0179e15a41a4a42b6d0b5fa6dd240c9b4cf0d2";
+    hash = "sha256-ZZgn5rsBzvZcnDWZfjMBPRg9QUz4FTq5UIPWfnwXHQs=";
+  };
+
+  meta = {
+    description = "A yazi plugin for browsing backwards and forwards in time via BTRFS / ZFS snapshots.";
+    homepage = "https://github.com/iynaix/time-travel.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
