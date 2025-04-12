From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] yaziPlugins.yatline: init at 0-unstable-2025-03-05
Date: Sat, 12 Apr 2025 00:17:41 +0000
Message-ID: <398038.patch.eaaa73e119a7@nixpkgs.nixlore.dev>
In-Reply-To: <398038@nixpkgs.nixlore.dev>
References: <398038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398038/commits/eaaa73e119a76b00155b473f5dcf9d27008999fb
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/yatline/default.nix       | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/yatline/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/yatline/default.nix b/pkgs/by-name/ya/yazi/plugins/yatline/default.nix
new file mode 100644
index 000000000000..8a247292af2c
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/yatline/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "yatline.yazi";
+  version = "0-unstable-2025-03-05";
+
+  src = fetchFromGitHub {
+    owner = "imsi32";
+    repo = "yatline.yazi";
+    rev = "6b0fc1ef5eca034460b4c69cb87c424103227a2e";
+    hash = "sha256-JiUik4umi+ujsJmHliUbLsIj7ZTKayrWAAM8HmRdjwk=";
+  };
+
+  meta = {
+    description = "Yazi plugin for customizing both header-line and status-line.";
+    homepage = "https://github.com/imsi32/yatline.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
