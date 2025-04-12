From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] yaziPlugins.rich-preview: init at 0-unstable-2025-01-18
Date: Sat, 12 Apr 2025 00:17:42 +0000
Message-ID: <398038.patch.65f7d2e429a0@nixpkgs.nixlore.dev>
In-Reply-To: <398038@nixpkgs.nixlore.dev>
References: <398038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398038/commits/65f7d2e429a08400abebec3b00d2bfb6f4da4475
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/rich-preview/default.nix  | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/rich-preview/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/rich-preview/default.nix b/pkgs/by-name/ya/yazi/plugins/rich-preview/default.nix
new file mode 100644
index 000000000000..2ed0f2425f31
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/rich-preview/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "rich-preview.yazi";
+  version = "0-unstable-2025-01-18";
+
+  src = fetchFromGitHub {
+    owner = "AnirudhG07";
+    repo = "rich-preview.yazi";
+    rev = "2559e5fa7c1651dbe7c5615ef6f3b5291347d81a";
+    hash = "sha256-dW2gAAv173MTcQdqMV32urzfrsEX6STR+oCJoRVGGpA=";
+  };
+
+  meta = {
+    description = "Preview file types using rich in Yazi.";
+    homepage = "https://github.com/AnirudhG07/rich-preview.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
