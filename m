From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] yaziPlugins.projects: init at 0-unstable-2025-03-02
Date: Sat, 12 Apr 2025 00:17:44 +0000
Message-ID: <398038.patch.23f650bd3656@nixpkgs.nixlore.dev>
In-Reply-To: <398038@nixpkgs.nixlore.dev>
References: <398038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398038/commits/23f650bd3656da13a90f94616d8b87616492a728
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/projects/default.nix      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/projects/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/projects/default.nix b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
new file mode 100644
index 000000000000..5657853d0002
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "projects.yazi";
+  version = "0-unstable-2025-03-02";
+
+  src = fetchFromGitHub {
+    owner = "MasouShizuka";
+    repo = "projects.yazi";
+    rev = "4f11eccf835556600a37730b383ee12f00d4fc59";
+    hash = "sha256-XHGlQn0Nsxh/WScz4v2I+IWvzGJ9QTXbB7zgSCPQ+E0=";
+  };
+
+  meta = {
+    description = "A yazi plugin that adds the functionality to save and load projects.";
+    homepage = "https://github.com/MasouShizuka/projects.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
