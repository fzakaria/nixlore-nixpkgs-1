From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.piper: init at 25.4.8-unstable-2025-04-13
Date: Wed, 16 Apr 2025 00:19:05 +0000
Message-ID: <399023.patch.0079cd6ada49@nixpkgs.nixlore.dev>
In-Reply-To: <399023@nixpkgs.nixlore.dev>
References: <399023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399023/commits/0079cd6ada49408394811a9a09d81d04173d4255
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ya/yazi/plugins/piper/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/piper/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/piper/default.nix b/pkgs/by-name/ya/yazi/plugins/piper/default.nix
new file mode 100644
index 000000000000..a3ccbff392ae
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/piper/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "piper.yazi";
+  version = "25.4.8-unstable-2025-04-13";
+
+  src = fetchFromGitHub {
+    owner = "yazi-rs";
+    repo = "plugins";
+    rev = "b12a9ab085a8c2fe2b921e1547ee667b714185f9";
+    hash = "sha256-LWN0riaUazQl3llTNNUMktG+7GLAHaG/IxNj1gFhDRE=";
+  };
+
+  meta = {
+    description = "Pipe any shell command as a previewer";
+    homepage = "https://yazi-rs.github.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
